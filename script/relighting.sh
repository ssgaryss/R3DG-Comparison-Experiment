output_dir="../autodl-tmp/output"
dataset="TensoIR_Syn"

# for TensoIR dataset (TensoIR Env map)
list="armadillo lego ficus hotdog"
for i in $list; do
    python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/snow/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/snow.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/city/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/city.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/bridge/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/bridge.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/courtyard/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/courtyard.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/fireplace/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/fireplace.hdr" --sample 128
    python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/forest/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/forest.hdr" --sample 128
    python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/night/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/night.hdr" --sample 128
    python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/sunset/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/sunset.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/sunset_000/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/sunset_000.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/sunset_120/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/sunset_120.hdr" --sample 128
    # python relighting.py -co configs/${dataset}/test/${i} --output "${output_dir}/relighting/test/sunset_240/${i}" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/sunset_240.hdr" --sample 128
done


# python relighting.py -co configs/TensoIR_Syn/lego --output "${output_dir}/relighting/TensoIR_Syn/lego" -e "../autodl-tmp/dataset/env_map/Environment_Maps/high_res_envmaps_2k/sunset.hdr" --sample_num 200 --video

# # teaser
# python relighting.py -co configs/teaser --output "${output_dir}/relighting/teaser_trace" -e "env_map/teaser.hdr" --sample 384
# python relighting.py -co configs/teaser --output "${output_dir}/relighting/teaser_refine" -e "env_map/teaser.hdr" --sample 24 --bake
# # for nerf_syn dataset
# python relighting.py -co configs/nerf_syn --video --output "${output_dir}/relighting/nerf_syn" -e "env_map/composition.hdr" --sample_num 384
# python relighting.py -co configs/nerf_syn_light --video --output "${output_dir}/relighting/nerf_syn_light" -e "env_map/composition.hdr" --sample_num 384
# # for tanks and temples dataset
# python relighting.py -co configs/tnt --video --output "${output_dir}/relighting/tnt" -e "env_map/ocean_from_horn.jpg" --sample_num 384
# python relighting.py -co configs/tnt --video --output "${output_dir}/relighting/tnt_shadow" -e "env_map/envmap_object_composition.hdr" --sample_num 384