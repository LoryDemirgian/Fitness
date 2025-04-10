import 'package:gymify/modules/home/domain/entities/item_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/service_locator.dart';
import '../../../../core/core_component/failure_component.dart';
import '../../../../core/core_component/pagination_list_view_component.dart';
import '../../../../core/utils/base_pagination_bloc/pagination_state.dart';
import '../blocs/items_pagination_bloc/items_pagination_bloc.dart';
import '../blocs/items_pagination_bloc/items_pagination_event.dart';

class ItemsPaginationScreen extends StatelessWidget {
  const ItemsPaginationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text(
          "Test Pagination",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) =>
        sl<ItemsPaginationBloc>()..add(const GetItemsPaginationEvent()),
        child: BlocConsumer<ItemsPaginationBloc,
            PaginationState<List<ItemEntity>>>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            if (state.isError) {
              return FailureComponent(failure: state.failure);
            } else if(state.isSuccess) {
              return PaginatedListView<ItemEntity>(
                padding: const EdgeInsetsDirectional.all(16),
                onRefresh: () {
                  context.read<ItemsPaginationBloc>().add(const RefreshItemsPaginationEvent());
                  context.read<ItemsPaginationBloc>().add(const GetItemsPaginationEvent());
                },
                onCallMoreData: () => context.read<ItemsPaginationBloc>().add(const GetMoreItemsPaginationEvent()),
                state: state,
                separatorBuilder: (context,index) => const SizedBox(height: 10),
                itemBuilder: (int index) => Center(
                  child: Container(
                    alignment: Alignment.center,
                    height: 200,
                    width: 200,
                    color: Theme.of(context).primaryColor,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "id: ${state.data![index].id}",
                          style: const TextStyle(
                              color: Colors.white, fontSize: 20),
                        ),
                        Text(
                          "name: ${state.data![index].name}",
                          style: const TextStyle(
                              color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }else{
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
