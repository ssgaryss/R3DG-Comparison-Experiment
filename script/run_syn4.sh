#!/bin/bash

root_dir="../autodl-tmp/dataset/Synthetic4Relight/"
output_dir="../autodl-tmp/output/Synthetic4Relight/"
# list="air_baloons chair hotdog jugs"
list="chair hotdog jugs"

for i in $list
do
    python train.py --eval \
        -s ${root_dir}${i} \
        -m ${output_dir}${i}/3dgs \
        --lambda_normal_render_depth 0.01 \
        --lambda_normal_smooth 0.02 \
        --lambda_mask_entropy 0.1 \
        --save_training_vis \
        --densify_grad_normal_threshold 1e-8 \
        --lambda_depth_var 1e-2

    python eval_nvs.py --eval \
        -m ${output_dir}${i}/3dgs \
        -c ${output_dir}${i}/3dgs/chkpnt30000.pth

    python train.py --eval \
        -s ${root_dir}${i} \
        -m ${output_dir}${i}/neilf \
        -c ${output_dir}${i}/3dgs/chkpnt30000.pth \
        --save_training_vis \
        --position_lr_init 0 \
        --position_lr_final 0 \
        --normal_lr 0 \
        --sh_lr 0 \
        --opacity_lr 0 \
        --scaling_lr 0 \
        --rotation_lr 0 \
        --iterations 50000 \
        --lambda_base_color_smooth 1 \
        --lambda_roughness_smooth 0.5 \
        --lambda_light_smooth 1 \
        --lambda_light 0.01 \
        -t neilf --sample_num 64 \
        --save_training_vis_iteration 200 \
        --lambda_env_smooth 0.01
    
    python eval_nvs.py --eval \
        -m ${output_dir}${i}/neilf \
        -c ${output_dir}${i}/neilf/chkpnt50000.pth \
        -t neilf

    python eval_relighting_syn4.py \
        -m ${output_dir}${i}/neilf \
        -c ${output_dir}${i}/neilf/chkpnt50000.pth \
        --sample_num 128
done