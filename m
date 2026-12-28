Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470696;
	b=jbSd/7nfVy1sFICBnR84s5lyUjEPbvJ1+BZ9zXekxY8komOTaaGOMi4DmZ9y89c4ekxN
	 FRN+mf1ETQtKNTZItXEmqBRRG5QLcsjqgJ6fzQqY/8u8uflabmYRPRAhozLHn4An7KF2S
	 Euot1eyiJzGARQ/KCjI76rjL3+t0wkErstUM+jRuoWkIW4vqFlMEC4xcqv1LYTCkN4CUH
	 qsdP5ZlvJjAW4A6TACGIA7PkpFeg5ohWk8Knd5ugbisPkOC7E/xXh8YIFeb6YT7BsHdPt
	 Y633qG4MReF2taXWigXbKtLfYUbYU8LACsiIFVkYWbIReeVWgvtiZpsD33BGilr/q+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470696;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OZ0GPR6Ae4yHOWttW5Zrd8Xaj1jRlsoeojhzPp8RY94=;
	b=PtmxPiSNFDTATkeWdT8euhqgD6CjL9LXiJ4RF93gCDMcfWsTJws9kBGQHqs6SioFuu5c
	 FMUDtiLMKlsorolYEowhvSLW0jrqGtSTIqbVZiMypNhA4TN4hGkU1lIbQgaBpKWvWrN0U
	 +KWYzpMLZQ0F60JC0tAk/fN2zRsoqeL6OUUgnf9QWky4fenRftTBU2fp+2uU8EpnMeooJ
	 nQVFIPTwQj2BNWRDT2stKpzBZ3uw4U/8c4SgdqiTP44SVjoRKh0BosEQUsXzu0gW3F6tW
	 0QCO8oQLrjxF8dJDkV5cBoY4sTG4agsTcUS1HX9n6sEqZ2P2oujLFDSB3VqGdFc+PNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPu3OzMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95901606A683;
	Mon, 28 Dec 2026 15:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPu3OzMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91CE1F000DA;
	Mon, 28 Dec 2026 15:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470696;
	bh=OZ0GPR6Ae4yHOWttW5Zrd8Xaj1jRlsoeojhzPp8RY94=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MPu3OzMRunnGc3D/rBuE3UBAE/IUIR2G8jst36bbJ1WHO6UlxT9J2GnEHhMdmE73r
	 vdkCacsfXPnsN3uIdwsp/9HwPkRKJ4bxzVB9sYTORJvIOqyTiaKUfPpPlkPhcMtw/w
	 1ubTjQTzeAB5F9eAiUi2YIVorJpb2bufbZi+/gotHQwIDUpRF6XBhh7KSf22nuaoMB
	 1xK6vEoX/HAXCJ/4x/3ih39NlB8ZiTT76eFR1toybVtlYT7J/iWRzRhncHlaouD8wC
	 9fW8Epdy9mucYnTUk8NK2gIDiWYmXBUzKkxGwgzNDXcfR76KC3d9ZwADldcMr1BzvH
	 oBvV3lSbscrmw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 41DEDF40066;
	Mon, 28 Dec 2026 10:11:35 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 28 Dec 2026 10:11:35 -0500
X-ME-Sender: <xms:J3wya25arNzdVVUvbEwYYbCsX6IHuqd1iAwEK-xZbd_E_ASo0wq0VA>
    <xme:J3wya6somGtOnY-xzrt_ce4C0mwcrreSKORdFjcOHNijyAuGu4i--zIpvYGQ7avvT
    KH4DQhb2531zNVAcWiFlSr01hbGuXnI4IoYAl6h6icXfLoZcVbX5U3d>
X-ME-Proxy-Cause: dmFkZTGYF3JbjWv55JkfUfh/jYASBdk7VNFK1P9Skoin6Up91gQ9OfjqX5QzLj8NWvGxxO
    +foO/IwnSB42EVYcLuPn26rGm37NdSb0tlXyRSfDTITvEyyG3+AliX0WPfywvP5S8hNKif
    8alAzBC+TaM1lGzkiVHWEQGVOrnt4OOlzNDG7fDCW6sdt6Bh2IPKNy9xGHuNoiUj1gsNmv
    rd82oanEP26k9oDCbzKWn/uAvjNIwcgwR9JnbzTyQ7dglzjYypQ3MGwhsoWpPCIlRqWB++
    hChRPmVtlnx8BxrO6+HXF278n8Qx1yGvtNRj+QwMavRL1wxXHBUNZ+pHb7t9X6tkg6I8mU
    q4Eq8N/vtkx7TaKEFFE9coD8jUMQLDVYw5qsuUq2ictawGca/N1RV7Aa47eg5f/5m2uT7W
    O0EKXzm8IJAmB09NhwrMzP5Sh2FV+yNZPlmkbTc8S/1HQY5K/2x9CLGhqBaIqEyiIHLqFu
    SKK1Pxa9jIBUUyy3VM1s2pBHmlfq5CfZ29cBsu0oUDEfpIMry9+buK2G75h6o2CTBdkNl+
    jJ3ct+tcTOzSIN5IsINSCnJjj+5qfGPBsWBmNTekrkeQOrkVRodTxUwJwrC4Tra27+btaa
    Nx7UNHprPhz+tf2w8QN8en1AIFPJXKfjDpZLQsNCZmm0fuw6z+FhJahqmH+Q
X-ME-Proxy: <xmx:J3wya3I1rV9BxG6gQH4ifqvnjuODysgM_ibzrsTGOZuWPY8aQCl1Nw>
    <xmx:J3wyaxrNSeHBZO_KjxCjg9omemR2IM6bawIegXsoBN2u7pZE0kSE6w>
    <xmx:J3wya9u6k3OwywHZk-E3Xqka0l__fHLx2udjelW7gXCnp0s0Sj-Nkw>
    <xmx:J3wyazKdVSl1yaOOAuz_Og7-js57VQuzJIeJRUNwjAYvwsI8ZIBujQ>
    <xmx:J3wya0q9tERsbWANatTzFJWM8bknW7GnUdAweCDyXMTuoaykk7c8_uES>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1CC7D7839B2; Mon, 28 Dec 2026 10:11:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AqVyUWd1heco
Date: Mon, 28 Dec 2026 10:11:14 -0500
From: "Chuck Lever" <cel@kernel.org>
To: luob87709@gmail.com
Cc: "Jeff Layton" <jlayton@kernel.org>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <50636ef6-5edd-4db4-b96f-57e3b4852a72@slotpi15m67>
In-Reply-To: 
 <179845953719.383.14510169410070925043.sunrpc-svcsock-callback-lock-v1@b4>
References: 
 <179845953719.383.14510169410070925043.sunrpc-svcsock-callback-lock-v1@b4>
Subject: Re: [PATCH] SUNRPC: serialize socket callbacks with sk_callback_lock in
 svcsock
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello, thanks for the report.


> - __udp_enqueue_schedule_skb() invokes sk->sk_data_ready() in softirq
>   context without lock_sock() or bh_lock_sock(),
> - TCP listening sockets invoke parent->sk_data_ready() from
>   tcp_child_process() without locking the parent socket, and
> - sock_wfree() invokes sk->sk_write_space() without lock_sock().
>
> As a result, svc_data_ready(), svc_write_space(),
> svc_tcp_listen_data_ready(), and svc_tcp_state_change() can read
> sk->sk_user_data concurrently with svc_sock_detach() and dereference
> svsk after svc_sock_free() has freed it:

None of the three callers listed invokes sk_state_change. Is there a
caller of sk_state_change that does not hold the socket lock? If not,
the description shouldn't list svc_tcp_state_change() as affected.


> Fixes: 069c225b8820 ("SUNRPC: lock the socket while detaching it")

Commit 069c225b8820 added lock_sock() and the sk_user_data = NULL
store to svc_sock_detach(). The callbacks read sk_user_data without a
lock before that commit as well, so it narrowed this race and did not
introduce it. Is there an earlier commit this tag should name?


> diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
> index 48c4c0ad720e..682970e6c737 100644
> --- a/net/sunrpc/svcsock.c
> +++ b/net/sunrpc/svcsock.c
> @@ -345,20 +345,24 @@ static void svc_sock_secure_port(struct svc_rqst *rqstp)
>   */
>  static void svc_data_ready(struct sock *sk)
>  {
> -	struct svc_sock	*svsk = (struct svc_sock *)sk->sk_user_data;
> +	void (*odata)(struct sock *sk) = NULL;
> +	struct svc_sock	*svsk;
>
>  	trace_sk_data_ready(sk);
>
> +	read_lock_bh(&sk->sk_callback_lock);
> +	svsk = sk->sk_user_data;

svc_data_ready() runs each time TCP queues received data on a
connected socket. Taking a BH-disabled rwlock there costs two atomic
operations on sk_callback_lock for every call, even when the lock is
not contended. I'd like to find a way to keep that cost out of the
socket receive path -- or the patch description / cover letter
should include measurements that demonstrate the performance cost
of the patch, as it is currently proposed, is acceptable.

<hand waving>

Notice that the callbacks do not need to exclude each other. They
need the svc_sock to stay allocated until they return. RCU can
provide that guarantee without a lock in the callbacks. AFAICT:

 - The four callbacks fetch the svc_sock with
   rcu_dereference_sk_user_data() inside rcu_read_lock().

 - svc_sock_detach() clears the pointer with
   rcu_assign_sk_user_data(sk, NULL).

 - svc_sock_free() defers kfree(svsk) until after a grace period.
   struct svc_sock does not have an rcu_head today, so one would
   need to be added for kfree_rcu().

rcu_assign_sk_user_data() and rcu_dereference_sk_user_data() also
order the store in svc_setup_socket() against the callbacks, so the
wmb()/rmb() pair can still go away.

With RCU, a callback can run after svc_sock_detach() has returned
and before the svc_sock is freed. Can you check that
svc_xprt_enqueue() and svc_xprt_deferred_close() are safe to call
on a transport that svc_delete_xprt() is tearing down? I believe
XPT_BUSY is still set at that point and svc_xprt_enqueue() returns
early, but each of the four callbacks needs to be checked carefully.

</hand waving>

Folks on netdev who know the socket callback code better than I do,
please chime in.


> @@ -366,15 +370,20 @@ static void svc_data_ready(struct sock *sk)
>   */
>  static void svc_write_space(struct sock *sk)
>  {
> -	struct svc_sock	*svsk = (struct svc_sock *)(sk->sk_user_data);
> +	void (*owspace)(struct sock *sk) = NULL;
> +	struct svc_sock	*svsk;
>
> +	read_lock_bh(&sk->sk_callback_lock);
> +	svsk = sk->sk_user_data;
>  	if (svsk) {
> -		/* Refer to svc_setup_socket() for details. */
> -		rmb();
>  		trace_svcsock_write_space(&svsk->sk_xprt, 0);
> -		svsk->sk_owspace(sk);
> +		owspace = svsk->sk_owspace;
>  		svc_xprt_enqueue(&svsk->sk_xprt);
>  	}
> +	read_unlock_bh(&sk->sk_callback_lock);
> +
> +	if (owspace)
> +		owspace(sk);

I wonder if this new logic can lose a wake-up on a TCP socket.
svc_xprt_enqueue() now runs before the saved sk_write_space callback.
On TCP the saved callback is sk_stream_write_space(), which clears
SOCK_NOSPACE:

net/core/stream.c:sk_stream_write_space() {
	if (__sk_stream_is_writeable(sk, 1) && sock) {
		sk_clear_nospace(sk);
	...
}

svc_xprt_enqueue() -> svc_xprt_ready() -> svc_tcp_has_wspace() tests
the same bit:

	return !test_bit(SOCK_NOSPACE, &svsk->sk_sock->flags);

__tcp_check_space() invokes sk_write_space only while SOCK_NOSPACE is
set. So svc_xprt_ready() sees the bit set and declines to enqueue the
transport, and then sk_stream_write_space() clears the bit. TCP does
not invoke sk_write_space again until SOCK_NOSPACE is set again, and a
transport with XPT_DATA set can sit unqueued.

The RCU version does not need to move the saved callbacks out of the
critical section, so each callback could keep its current order.


-- 
Chuck Lever
