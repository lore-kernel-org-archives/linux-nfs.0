Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389287;
	b=WxErq4cV9X0JT4g1Ww8Jew0vE+6oqk9EMmPK1t2cXIniqEj5g6Xa3C7EpEeVOhZK1pzX
	 IhZY1sz7msMDVePRp7NFFn6tStUzycsuExZ0NRwnvdSpmPDt0VWaLGl/BGkoDOhFb8wOc
	 MiByzHexKP0LVJx/Bvh8ge6zDHmRWUhZy+KKuwOS5ygIXW9sl0XDsh6PU8g9E1K7JrgOU
	 qajC7KmdJhjKzbMyBrD6NwOBbn0hkKwIOzR70+XTXfN7+5H/dXdKNEtSoT1ungutUYAgp
	 pUGfFF03sg4nwVUG3DkW+IHbrYCQEyS4FPUcIxCDL8wy283cxyFbuC13dJbYgzeqzWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389287;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=COyvcPcMu8p1R0xKuos7iU+0jlbCB9J3JCoKlpgswq4=;
	b=xYeKakNLA2SIl3cWfvWUHZbNzn41urrjN3tViJpwk8+lR0F37Yzw9uagxYnvU/JCKKIY
	 G9addj/3SnyYZ2dQPL1XC+Jkp84UGYK7sZIH1EL/vsEI4YUjM6u0B9rPnRxKm4t/FiyJv
	 jWTa3w8fe3WaRJ9q0Ns3QyCmAOOirvqj4QAp6MiRUb5ChC0F3y3RqaNX7e03pekuih0fk
	 ti+xbO1gkRccqW5O0rSP6i+nCWrIquWS9Nk9IJzER518RArcUTe9LLv53zL84GOsx0fvr
	 Wvk60D4sfvs3IiL4H9Fei3rA1vZRIcBV2pOqrr//J+8cs+WZkWTpSSB/XGg8Mhv8g2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf8JGuCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3396606A31D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 02:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf8JGuCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83E11F01565;
	Wed, 16 Dec 2026 02:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389286;
	bh=COyvcPcMu8p1R0xKuos7iU+0jlbCB9J3JCoKlpgswq4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Pf8JGuCoMMAWZ5jXi6BzFvxl93djTJ1P1SeqKQ35Mmz31M9HZ1DznXnyPX2srluoK
	 ugAvwGrs0MmDfAAu6ec5LR1cI1dwpc4hANqGdg5vz7R4lLgkuBROt3GrzMo/CkBN5C
	 a7jRw2PcWjRySnpAVlicw4b4XPwtHNcHoL2/NeRpqf2PXV+tLeX5YMpCuZ7wXF1w8w
	 UILSGJQpp9EpLdHz9J36/g+2/lQsaftfek9AwkNUFs1KXLvexxeBIj8Vt7RArUeO9H
	 3IT/WN7m5AU8mNO5+2A8CkRGm/pxAKBHVK4u7uixJXlGWCXCR2LgRuVygY5JtcOE9P
	 pa8PjdV0hf0Vw==
Message-ID: <da37748dc53e586b22753f85c9eeaf348d602094.camel@kernel.org>
Subject: Re: [PATCH 2/2] NFSv4.1: Serialize CLOSE and OPEN_DOWNGRADE per
 nfs4_state
From: Trond Myklebust <trondmy@kernel.org>
To: Achilles Gaikwad <achillesgaikwad@gmail.com>, Anna Schumaker
	 <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org
Date: Tue, 15 Dec 2026 21:48:04 -0500
In-Reply-To: <20261214230029.17198-3-achillesgaikwad@gmail.com>
References: <20261214230029.17198-1-achillesgaikwad@gmail.com>
	 <20261214230029.17198-3-achillesgaikwad@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 18:00 -0500, Achilles Gaikwad wrote:
> Since commit 63f5f796af61 ("NFSv4.1: Allow parallel
> OPEN/OPEN_DOWNGRADE/CLOSE"), NFSv4.1+ CLOSE and OPEN_DOWNGRADE tasks
> no
> longer serialize on the open owner's so_seqid (calldata->arg.seqid is
> NULL). Because the NFS_O_*_STATE flags remain set in nfs4_state-
> >flags
> until the RPC completes, two concurrent tasks can put CLOSE or
> OPEN_DOWNGRADE for the same nfs4_state on the wire at once: e.g. a
> writer closing (OPEN_DOWNGRADE) while the last reader closes (CLOSE)
> before it completes, or a CLOSE that hits NFS4ERR_OLD_STATEID from a
> racing OPEN and restarts while another CLOSE for the new open also
> runs.
>=20
> The server closes the open state on the first CLOSE and replies
> NFS4ERR_BAD_STATEID to the other call. A refused CLOSE wastes a round
> trip; a refused OPEN_DOWNGRADE goes through nfs4_close_done() into
> nfs4_async_handle_exception(), marking the stateid invalid and
> scheduling state recovery.
>=20
> Add NFS_STATE_CLOSE_CLAIMED to nfs4_state->flags, a shared waitqueue
> so_close_wq to struct nfs4_state_owner, and a state_claimed boolean
> to
> struct nfs4_closedata. In nfs4_close_prepare(), under sp->so_lock,
> NFSv4.1+ tasks that need to send CLOSE or OPEN_DOWNGRADE atomically
> claim NFS_STATE_CLOSE_CLAIMED or sleep on sp->so_close_wq until the
> active task finishes. Release the claim and wake sp->so_close_wq
> under
> sp->so_lock on every sleep and exit path (out_release, out_no_action,
> nfs4_wait_on_layoutreturn(), failed nfs4_setup_sequence(), and
> nfs4_free_closedata()). Holding sp->so_lock across both
> test_and_set_bit() plus rpc_sleep_on() and clear_bit() plus
> rpc_wake_up() avoids lost wakeups.

Why would we do all this instead of just fixing nfs4_close_done to
ignore the BAD_STATEID error on OPEN_DOWNGRADE if the file is already
closed?

If your application involves opening and closing the same file over and
over again in rapid succession, I'd expect the server to be handing out
a delegation.

Even if the server doesn't do that, I'm still not convinced that
serialising is a good solution. It just makes the performance less
predictable, because if the OPEN_DOWNGRADE call gets queued up first
(which should normally be the case) then you now have to wait for 1
round trip before you can send the CLOSE.

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
