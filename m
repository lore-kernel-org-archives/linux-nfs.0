Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035098;
	b=zlWT0Ql/LAtoZCvXMxJcgpt8mbul6HIyJWQLp+up8xeChcjDWc3ePOf7wZGLBo4xhKZW
	 5SE15IWhCpE5+5zOiFzyONFfHVbUFEgfFgolefxEwRxdscdXwLq6P1eOZ5Irj0k0dKo4D
	 7GpJx8udZy2QVUc/W+mnSjH9hgC3L1kd48117hQBQXh9xKxOJsHuy99GuQgEjG7x9fEYQ
	 LE6kveDgppYwJAZnPTN6Kw4pYkwc+Gwo8qmlX1wXiEpR9y0G0IhAEvkZZEvykOuAX2uj2
	 QDQ1gZuqV7udDwnA/S1KckD3OJorB1C11RUWOwwQSrs6w4xkOJzE6OVOiktuH8/eoYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035098;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=tmT3QIhB8I7Yq4rd74AhxSQT33v/jaqq1eFUuhDSlvg=;
	b=chSoCyLRUKDPJ+dYLCm4HqfGXv1Ih4QutEyI8wmi5nU3cgSoIfxyOB4Pc9SMtVbkhp0+
	 dpVeQZ4pQybWN5g3FZ4n6lc5p9j8Bf6giVpQzDVx81rFujtI5ZseVTEQXDcajO0vSPnLJ
	 qSQRxGN2EHai2T4c8g7HRmd5DFlWIhf4SpovCKhuOQnMOIKA5tA/aSidd3nX0lcs09ZUS
	 N013Z0BnsVlAtz7Cu84agHrlObHzJxHGBLamOTCsweFe7f+FWoRHtoJvLYI9CiWjRapQ9
	 MFZYPitRCHykkguBjZy432GDXZ8eZNFyyriQL4hAORujjng5vxDAag0nrcYpS+uq+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L82zXKVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D39606A31D
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 00:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L82zXKVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230F61F00936;
	Sat, 12 Dec 2026 00:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035097;
	bh=tmT3QIhB8I7Yq4rd74AhxSQT33v/jaqq1eFUuhDSlvg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L82zXKVuOWmZNsNZwtMqjjQC0h/LFrzMqmRnBObki7e3ZHIC3Emk5yL4sVeQLWa2h
	 SylaRbEgYbmqQ/Lv2L/9cpYaMDH/t/2S5ZQXA5GPkDSnjGs+gUkblYWbc9vAESel1S
	 9V/wBdzXQG0GxYI9eoAyPMi3lHoZEN7L1zi9ajh1A4izmVUQKjlvTxYMOw9cVYcwV3
	 F9yd2NKtwNekgAbydAPfb4AFZw+U+yP6ZCkS3/Eizy/l58acxQJYKhdvAS9bI2OlVf
	 5qapFXC4vOBIDY/MfiJNiFrcRfTdU3zUvBA485C9Y5FOmVYYN9cc9s0MY4MAQ1SQ+A
	 gefcl85m6pygA==
Message-ID: <4bbab6112d8761469f129179da01781b9879f1b7.camel@kernel.org>
Subject: Re: [PATCH v5 0/3] SUNRPC: Reduce send-side lock contention for
 NFSD TCP sockets
From: Jeff Layton <jlayton@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, Olga
 Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom
 Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
Date: Fri, 11 Dec 2026 19:24:55 -0500
In-Reply-To: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
References: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 15:05 -0500, Chuck Lever wrote:
> When several NFSD threads send replies on one TCP connection, the
> threads serialize on xpt_mutex. A sender that finds the mutex held spins
> while the owner runs, and profiling high-throughput workloads shows
> about 15% of cycles in that spin-wait path.
>=20
> After this series, senders queue their records on an llist, and one
> thread, the combiner, writes every queued record to the socket.
> XPT_SENDING replaces xpt_mutex on the TCP send path. Each record in
> a batch except the last goes out with MSG_MORE, so a batch of small
> replies leaves in fewer segments.
>=20
> NFSv4.1 backchannel Calls share the connection with fore channel
> replies. Currently bc_sendto() in xprtsock.c sends the Calls and
> takes xpt_mutex on its own. Moving the Calls onto
> the server's TCP send path comes first (patch 1), so the combiner
> serializes both kinds of record. Because an rpciod worker can then
> be the combiner, each combiner sends one batch and hands off to a
> queued sender (patch 2).
>=20
> Earlier postings also added a receiver kthread per connection on the
> receive side, and a reviewer objected to the kthread. The receive
> path now uses ->read_sock instead, merged in v7.4-rc1, and this
> series now covers only the send side.
>=20
> Tested against a Linux NFS client over TCP, with NFSD built with
> KASAN, lockdep, and DEBUG_ATOMIC_SLEEP. cthon04 passed over NFSv3,
> NFSv4.0, NFSv4.1, and NFSv4.2. A stress test ran 64 threads of
> GETATTR, LOOKUP, READDIR, and large READ over one NFSv4.2
> connection. During that load, writes from an NFSv3 mount drove 601
> CB_RECALLs onto the same connection. Every READ payload verified,
> and NFSD logged no warnings.
>=20
> Tracing tcp_sendmsg() on the NFSD host showed about three records per
> send batch. Backchannel Calls went out in the same batches as
> replies, with both nfsd threads and rpciod workers acting as the
> combiner. The record marker allocation failure paths were not
> exercised.
>=20
> ---
> Changes in v5:
> - Hold Calls on a closing transport until bc_close() (sashiko).
> - Skip markers behind a record xdr_buf_to_bvec() rejects (sashiko).
> - Link to v4: https://patch.msgid.link/20261209-svctcp-next-v4-0-0b62c56c=
01ef@kernel.org
>=20
> Changes in v4:
> - Disconnect the backchannel rpc_xprt on a closing svc_xprt (sashiko).
> - Skip marker allocation once the batch cannot be sent (sashiko).
> - Correct the retry path named in patch 1's message (sashiko).
> - Link to v3: https://patch.msgid.link/20261207-svctcp-next-v3-0-9782b891=
082c@kernel.org
>=20
> Changes in v3:
> - Drop the receive-side patches, superseded by ->read_sock in v7.4.
> - Drop the TCP buffer sizing patch.
> - Drop the datagram usercopy patch from this series.
> - Drop the XPT flag list patch, merged in v7.1.
> - Convert the backchannel send path first, ahead of flat combining.
> - Replace xpt_mutex on the TCP send path with an XPT_SENDING bit.
> - Wait for the combiner without a timeout or a mutex fallback.
> - Limit each combiner to one batch, then hand off to a waiter.
> - Send backchannel Calls without MSG_SPLICE_PAGES.
> - Restore MSG_MORE, with record markers allocated before any write.
> - Link to v2: https://patch.msgid.link/20260210162025.2356389-1-cel@kerne=
l.org
>=20
> Changes in v2:
> - Drop the affinity scope patch
> - Skip user memory hardening for kernel-to-kernel copies
> - Avoid invoking wake_up when the receive is already running
> - Refactor svc_tcp_receiver_thread() for legibility
> - Do not set MSG_MORE during batched sends
> - Link to v1: https://patch.msgid.link/20260205155729.6841-1-cel@kernel.o=
rg
>=20
> ---
> Chuck Lever (3):
>       SUNRPC: Send backchannel Calls through the server's TCP send path
>       SUNRPC: Implement flat combining for TCP socket sends
>       SUNRPC: Set MSG_MORE on all but the last record in a send batch
>=20
>  include/linux/sunrpc/svc_xprt.h |   3 +-
>  include/linux/sunrpc/svcsock.h  |  10 +-
>  include/trace/events/sunrpc.h   |   1 +
>  net/sunrpc/svcsock.c            | 398 ++++++++++++++++++++++++++++++++--=
------
>  net/sunrpc/xprtsock.c           |  73 +++-----
>  5 files changed, 363 insertions(+), 122 deletions(-)
> ---
> base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
> change-id: 20261127-svctcp-next-f20668e002d1
>=20
> Best regards,
> -- =20
> Chuck Lever <cel@kernel.org>

Sashiko has some comments around performance on patch #2, but I'm
assuming you've decided to waive those off.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
