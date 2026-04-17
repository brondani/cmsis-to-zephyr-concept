set(CMSIS_PACK_ROOT $ENV{CMSIS_PACK_ROOT})
cmake_path(SET ARM_CMSIS_DSP NORMALIZE "${CMSIS_PACK_ROOT}/ARM/CMSIS-DSP/1.16.2")
cmake_path(SET ARM_CMSIS_NN NORMALIZE "${CMSIS_PACK_ROOT}/ARM/CMSIS-NN/7.0.0")
cmake_path(SET PYTORCH_EXECUTORCH NORMALIZE "${CMAKE_CURRENT_LIST_DIR}/../../../../packs/PyTorch.ExecuTorch.1.1.0-rc1-build.12")

if(NOT EXISTS "${PYTORCH_EXECUTORCH}/PyTorch.ExecuTorch.pdsc")
  # Fallback to CMSIS_PACK_ROOT
  cmake_path(SET PYTORCH_EXECUTORCH NORMALIZE "${CMSIS_PACK_ROOT}/PyTorch/ExecuTorch/1.1.0-rc1-build.12")
endif()

if(NOT EXISTS "${ARM_CMSIS_DSP}/ARM.CMSIS-DSP.pdsc"
  OR NOT EXISTS "${ARM_CMSIS_NN}/ARM.CMSIS-NN.pdsc"
  OR NOT EXISTS "${PYTORCH_EXECUTORCH}/PyTorch.ExecuTorch.pdsc")
  message(FATAL_ERROR "Pack(s) not found. Set pack path or CMSIS_PACK_ROOT.")
endif()

zephyr_compile_definitions(
  ET_LOG_ENABLED=0
  ARMCM55
  _RTE_
)

# RTE_Components.h (CMSIS-Pack component selection header)
zephyr_include_directories(
  "${CMAKE_CURRENT_LIST_DIR}"
)

# Pre_Include_Global.h (CMSIS-Pack global pre-include header)
zephyr_compile_options(
  "SHELL:-include \"${CMAKE_CURRENT_LIST_DIR}/Pre_Include_Global.h\""
)

# ── ARM::CMSIS:DSP&Source ─────────────────────────────────────────────────
if(CONFIG_CMSIS_CMSIS_DSP_ARM_CMSIS_DSP_SOURCE)

  zephyr_library_named(cmsis_dsp_arm_cmsis_dsp_source)

  zephyr_library_sources(
    "${ARM_CMSIS_DSP}/Source/BasicMathFunctions/BasicMathFunctions.c"
    "${ARM_CMSIS_DSP}/Source/BasicMathFunctions/BasicMathFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/BayesFunctions/BayesFunctions.c"
    "${ARM_CMSIS_DSP}/Source/BayesFunctions/BayesFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/CommonTables/CommonTables.c"
    "${ARM_CMSIS_DSP}/Source/CommonTables/CommonTablesF16.c"
    "${ARM_CMSIS_DSP}/Source/ComplexMathFunctions/ComplexMathFunctions.c"
    "${ARM_CMSIS_DSP}/Source/ComplexMathFunctions/ComplexMathFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/ControllerFunctions/ControllerFunctions.c"
    "${ARM_CMSIS_DSP}/Source/DistanceFunctions/DistanceFunctions.c"
    "${ARM_CMSIS_DSP}/Source/DistanceFunctions/DistanceFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/FastMathFunctions/FastMathFunctions.c"
    "${ARM_CMSIS_DSP}/Source/FastMathFunctions/FastMathFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/FilteringFunctions/FilteringFunctions.c"
    "${ARM_CMSIS_DSP}/Source/FilteringFunctions/FilteringFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/InterpolationFunctions/InterpolationFunctions.c"
    "${ARM_CMSIS_DSP}/Source/InterpolationFunctions/InterpolationFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/MatrixFunctions/MatrixFunctions.c"
    "${ARM_CMSIS_DSP}/Source/MatrixFunctions/MatrixFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/QuaternionMathFunctions/QuaternionMathFunctions.c"
    "${ARM_CMSIS_DSP}/Source/SVMFunctions/SVMFunctions.c"
    "${ARM_CMSIS_DSP}/Source/SVMFunctions/SVMFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/StatisticsFunctions/StatisticsFunctions.c"
    "${ARM_CMSIS_DSP}/Source/StatisticsFunctions/StatisticsFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/SupportFunctions/SupportFunctions.c"
    "${ARM_CMSIS_DSP}/Source/SupportFunctions/SupportFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/TransformFunctions/TransformFunctions.c"
    "${ARM_CMSIS_DSP}/Source/TransformFunctions/TransformFunctionsF16.c"
    "${ARM_CMSIS_DSP}/Source/WindowFunctions/WindowFunctions.c"
  )

  zephyr_include_directories(
    "${ARM_CMSIS_DSP}/Include"
    "${ARM_CMSIS_DSP}/PrivateInclude"
  )

endif()

# ── ARM::CMSIS:NN Lib ─────────────────────────────────────────────────────
if(CONFIG_CMSIS_CMSIS_NN_ARM_CMSIS_NN_LIB)

  zephyr_library_named(cmsis_nn_arm_cmsis_nn_lib)

  zephyr_library_sources(
    "${ARM_CMSIS_NN}/Source/ActivationFunctions/arm_nn_activation_s16.c"
    "${ARM_CMSIS_NN}/Source/ActivationFunctions/arm_relu6_s8.c"
    "${ARM_CMSIS_NN}/Source/ActivationFunctions/arm_relu_q15.c"
    "${ARM_CMSIS_NN}/Source/ActivationFunctions/arm_relu_q7.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_add_s16.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_add_s8.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_mul_acc_s16.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_mul_s16.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_mul_s16_batch_offset.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_mul_s16_s8.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_elementwise_mul_s8.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_maximum_s8.c"
    "${ARM_CMSIS_NN}/Source/BasicMathFunctions/arm_minimum_s8.c"
    "${ARM_CMSIS_NN}/Source/ConcatenationFunctions/arm_concatenation_s8_w.c"
    "${ARM_CMSIS_NN}/Source/ConcatenationFunctions/arm_concatenation_s8_x.c"
    "${ARM_CMSIS_NN}/Source/ConcatenationFunctions/arm_concatenation_s8_y.c"
    "${ARM_CMSIS_NN}/Source/ConcatenationFunctions/arm_concatenation_s8_z.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_1_x_n_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_1_x_n_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_1x1_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_1x1_s4_fast.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_1x1_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_1x1_s8_fast.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_even_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_get_buffer_sizes_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_get_buffer_sizes_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_get_buffer_sizes_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_wrapper_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_wrapper_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_convolve_wrapper_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_3x3_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_fast_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_get_buffer_sizes_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_get_buffer_sizes_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_get_buffer_sizes_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_s4_opt.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_s8_opt.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_wrapper_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_wrapper_s4.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_depthwise_conv_wrapper_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_nn_depthwise_conv_s8_core.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_nn_mat_mult_kernel_row_offset_s8_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_nn_mat_mult_kernel_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_nn_mat_mult_kernel_s4_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_nn_mat_mult_kernel_s8_s16.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_nn_mat_mult_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_transpose_conv_get_buffer_sizes_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_transpose_conv_s8.c"
    "${ARM_CMSIS_NN}/Source/ConvolutionFunctions/arm_transpose_conv_wrapper_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_batch_matmul_s16.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_batch_matmul_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_get_buffer_sizes_s16.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_get_buffer_sizes_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_per_channel_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_s16.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_s4.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_fully_connected_wrapper_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_vector_sum_s8.c"
    "${ARM_CMSIS_NN}/Source/FullyConnectedFunctions/arm_vector_sum_s8_s64.c"
    "${ARM_CMSIS_NN}/Source/LSTMFunctions/arm_lstm_unidirectional_s16.c"
    "${ARM_CMSIS_NN}/Source/LSTMFunctions/arm_lstm_unidirectional_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_depthwise_conv_nt_t_padded_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_depthwise_conv_nt_t_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_depthwise_conv_nt_t_s4.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_depthwise_conv_nt_t_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_lstm_calculate_gate_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_lstm_calculate_gate_s8_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_lstm_step_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_lstm_step_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mul_core_1x_s4.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mul_core_1x_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mul_core_4x_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mult_nt_interleaved_t_even_s4.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mult_nt_t_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mult_nt_t_s4.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mult_nt_t_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_mat_mult_nt_t_s8_s32.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_transpose_conv_row_s8_s32.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mul_result_acc_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mul_result_acc_s8_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mult_t_per_ch_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mult_t_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mult_t_s16_s16.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mult_t_s4.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mult_t_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nn_vec_mat_mult_t_svdf_s8.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_nntables.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_q7_to_q15_with_offset.c"
    "${ARM_CMSIS_NN}/Source/NNSupportFunctions/arm_s8_to_s16_unordered_with_offset.c"
    "${ARM_CMSIS_NN}/Source/PadFunctions/arm_pad_s8.c"
    "${ARM_CMSIS_NN}/Source/PoolingFunctions/arm_avgpool_get_buffer_sizes_s16.c"
    "${ARM_CMSIS_NN}/Source/PoolingFunctions/arm_avgpool_get_buffer_sizes_s8.c"
    "${ARM_CMSIS_NN}/Source/PoolingFunctions/arm_avgpool_s16.c"
    "${ARM_CMSIS_NN}/Source/PoolingFunctions/arm_avgpool_s8.c"
    "${ARM_CMSIS_NN}/Source/PoolingFunctions/arm_max_pool_s16.c"
    "${ARM_CMSIS_NN}/Source/PoolingFunctions/arm_max_pool_s8.c"
    "${ARM_CMSIS_NN}/Source/ReshapeFunctions/arm_reshape_s8.c"
    "${ARM_CMSIS_NN}/Source/SVDFunctions/arm_svdf_get_buffer_sizes_s8.c"
    "${ARM_CMSIS_NN}/Source/SVDFunctions/arm_svdf_s8.c"
    "${ARM_CMSIS_NN}/Source/SVDFunctions/arm_svdf_state_s16_s8.c"
    "${ARM_CMSIS_NN}/Source/SoftmaxFunctions/arm_nn_softmax_common_s8.c"
    "${ARM_CMSIS_NN}/Source/SoftmaxFunctions/arm_softmax_s16.c"
    "${ARM_CMSIS_NN}/Source/SoftmaxFunctions/arm_softmax_s8.c"
    "${ARM_CMSIS_NN}/Source/SoftmaxFunctions/arm_softmax_s8_s16.c"
    "${ARM_CMSIS_NN}/Source/SoftmaxFunctions/arm_softmax_u8.c"
    "${ARM_CMSIS_NN}/Source/TransposeFunctions/arm_transpose_s8.c"
  )

  zephyr_include_directories(
    "${ARM_CMSIS_NN}/Include"
  )

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Runtime ──────────────────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_RUNTIME)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_runtime)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/runtime/backend/interface.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/core/evalue.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/core/exec_aten/util/tensor_shape_to_c_string.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/core/exec_aten/util/tensor_util_portable.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/core/portable_type/tensor_impl.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/core/tag.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/core/tensor_layout.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/executor/method.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/executor/method_meta.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/executor/program.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/executor/pte_data_map.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/executor/tensor_parser_exec_aten.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/executor/tensor_parser_portable.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/kernel/operator_registry.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/platform/abort.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/platform/default/minimal.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/platform/log.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/platform/platform.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/platform/profiler.cpp"
    "${PYTORCH_EXECUTORCH}/src/runtime/platform/runtime.cpp"
    "${PYTORCH_EXECUTORCH}/src/schema/extended_header.cpp"
  )

  zephyr_include_directories(
    "${PYTORCH_EXECUTORCH}/include"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Kernel Utils ─────────────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_KERNEL_UTILS)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_kernel_utils)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/activation_ops_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/advanced_index_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/arange_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/broadcast_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/copy_ops_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/delinearize_index.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/distance_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/dtype_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/grid_sampler_2d_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/index_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/kernel_ops_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/matmul_ops_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/normalization_ops_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/padding_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/reduce_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/repeat_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/select_copy_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/slice_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/stack_util.cpp"
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/util/upsample_util.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Kernel Registration ──────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_KERNEL_REGISTRATION)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_kernel_registration)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/registration/RegisterAllKernels.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Backend EthosU ───────────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_BACKEND_ETHOSU)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_backend_ethosu)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/backends/arm/runtime/EthosUBackend.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/arm/runtime/VelaBinStream.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Platform Bare-Metal ──────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_PLATFORM_BARE_METAL)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_platform_bare_metal)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/stubs/posix_stub.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Stubs RandomOps ──────────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_STUBS_RANDOMOPS)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_stubs_randomops)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/stubs/random_ops_stubs.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Quantized quantize ─────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE AND NOT PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE_INCLUDED)

  set(PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE_INCLUDED TRUE)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_operators_quantized_quantize)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/quantized/cpu/op_quantize.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Quantized dequantize ───
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE AND NOT PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE_INCLUDED)

  set(PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE_INCLUDED TRUE)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_operators_quantized_dequantize)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/quantized/cpu/op_dequantize.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Backend CortexM ──────────────────
if(CONFIG_CMSIS_EXECUTORCH_PYTORCH_MACHINE_LEARNING_EXECUTORCH_BACKEND_CORTEXM)

  zephyr_library_named(executorch_pytorch_machine_learning_executorch_backend_cortexm)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_dequantize_per_tensor.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_maximum.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_minimum.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantize_per_tensor.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantized_add.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantized_avg_pool2d.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantized_conv2d.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantized_depthwise_conv2d.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantized_linear.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_quantized_mul.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_softmax.cpp"
    "${PYTORCH_EXECUTORCH}/src/backends/cortex_m/ops/op_transpose.cpp"
    #"${PYTORCH_EXECUTORCH}/src/backends/cortex_m/test/op_dequantize_per_tensor_test.cpp"
    #"${PYTORCH_EXECUTORCH}/src/backends/cortex_m/test/op_quantize_per_tensor_test.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Quantized dequantize ───
if(CONFIG_CMSIS_MODEL1_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE AND NOT PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE_INCLUDED)

  set(PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE_INCLUDED TRUE)

  zephyr_library_named(model1_pytorch_machine_learning_executorch_operators_quantized_dequantize)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/quantized/cpu/op_dequantize.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Quantized quantize ─────
if(CONFIG_CMSIS_MODEL1_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE AND NOT PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE_INCLUDED)

  set(PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE_INCLUDED TRUE)

  zephyr_library_named(model1_pytorch_machine_learning_executorch_operators_quantized_quantize)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/quantized/cpu/op_quantize.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable add ───────────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_ADD)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_add)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_add.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable exp ───────────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_EXP)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_exp)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_exp.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable mul ───────────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_MUL)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_mul)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_mul.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable reciprocal ────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_RECIPROCAL)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_reciprocal)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_reciprocal.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable sigmoid ───────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_SIGMOID)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_sigmoid)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_sigmoid.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable sum ───────────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_SUM)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_sum)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_sum.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Portable unsqueeze_copy 
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_PORTABLE_UNSQUEEZE_COPY)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_portable_unsqueeze_copy)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/portable/cpu/op_unsqueeze_copy.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Quantized dequantize ───
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE AND NOT PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE_INCLUDED)

  set(PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_DEQUANTIZE_INCLUDED TRUE)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_quantized_dequantize)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/quantized/cpu/op_dequantize.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()

# ── PyTorch::Machine Learning:ExecuTorch:Operators Quantized quantize ─────
if(CONFIG_CMSIS_MODEL2_PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE AND NOT PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE_INCLUDED)

  set(PYTORCH_MACHINE_LEARNING_EXECUTORCH_OPERATORS_QUANTIZED_QUANTIZE_INCLUDED TRUE)

  zephyr_library_named(model2_pytorch_machine_learning_executorch_operators_quantized_quantize)

  zephyr_library_sources(
    "${PYTORCH_EXECUTORCH}/src/kernels/quantized/cpu/op_quantize.cpp"
  )

  zephyr_library_compile_options(-std=c++17 -fno-rtti -fno-exceptions)

endif()
