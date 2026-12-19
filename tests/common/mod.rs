#![ allow( dead_code, unused_imports ) ]

pub mod actors;


pub mod import
{
	pub use
	{
		async_executors :: { *                                                                                    } ,
		futures         :: { channel::*, future::FutureExt, stream, task::{ Spawn, SpawnExt }, SinkExt, StreamExt } ,
		std             :: { error::Error, marker::PhantomData, num::NonZeroUsize                                 } ,
		std             :: { sync::{ atomic::Ordering::SeqCst, Arc, Mutex }                                       } ,
		thespis         :: { *                                                                                    } ,
		thespis_impl    :: { *                                                                                    } ,
		tracing         :: { error_span, trace                                                                    } ,
		tracing_futures :: { Instrument                                                                           } ,
	};
}


pub fn init_tracing()
{
	let _ = tracing_subscriber::fmt::Subscriber::builder()

		.with_max_level( tracing::Level::TRACE )
		.try_init();
}
