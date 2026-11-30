Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048810;
	b=f7tXziAm7Fyu86hqZLmZhkRYJgQ7Y6DafaJN71URWirIoEJ/ZhKYutf0aqKTNHMGEuuG
	 Q7crpgZ7VqIlksN7ztcMqDbTvTDAkIg55psx11SWjYNKH+X90iWpQsBmKgtb2ez5DdwpO
	 GBkYvwZmi52RTDry0YtSZj2cPpjivekNvLEHIFIPIOvHSfwywpIcX4RNH/o1bZNtJgGkA
	 1K3otdPl2o5oDIWxAQmpPvcV/OyCYbg7mEBDVWVI1uzhCq0aOB3eCKRoA0SgUCG1tLX91
	 aXw+Z8zLJT669ukNncrvfM8R4qn9sPSScZWfIcfVedJNeph9bneBVJx8+5rKcjy2fng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048810;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MSOkVIxpqN+IRkCZhGevdavnMHym/8d9fEE4PpZBa64=;
	b=Ix/AhQPCTd/xHy2wQrkD1zHjm9qmx2fsMJfLMne776fzfBX1vxXfOGIDbSACo6Jjl3g9
	 yH/6oGG92KQ2TbQ/uv166LLYTIwrN5qc0SOyqKgAK4NNgBxuLzfHQmPJMqlNmL2jqbQ+/
	 bDtfMd3leHvZxL6EFhao39N3n2ftd9n2i+VBGsm4aHWDXEJKOx+bzKitLyerb70DYPbzv
	 7cLxXyKVL57kWZPhubHls8HhIQihpEe3fieHGLrKWnxve0uqIfUxkJzh5sHBGtKgXKYIn
	 db7Qoo9bvOqUsYEqnrUFObQXJSqgXYrDLY4E/TCNcFvySFkGShtqbRtHSOH0120vL2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Suyn8M4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D166606A33B;
	Mon, 30 Nov 2026 14:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Suyn8M4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74A611F00935;
	Mon, 30 Nov 2026 14:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048809;
	bh=MSOkVIxpqN+IRkCZhGevdavnMHym/8d9fEE4PpZBa64=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Suyn8M4x8mlxWuVijo8W5VCkQLlFSjQ7NHsdrMLRlhCQUkwiHuQVTvQvqbJigte6F
	 kZvFJ2jXL83T5bv6Stot0hZ3tRc2dmGepJvpcLtyNj9scF+Co46LICZoUcURrGro/0
	 goWAG3A/uJxYyjkV+olmRNVxka4G35mor0dKHWmJmy0FMZHO/g5H8DeqWvBDItPW62
	 DD3dYMUMUVMr9Um+u79w+hIPQzShLrO9NP1NmDJgw67n2jmti1e/Q5lsSyP8Th5n7Y
	 7bRpfb90U96YgUaaYWBx+byJhf1BccxUOKADXKNuXpYYfBQkME3FxNmLiqWkhx/teF
	 VjDWaRub6wEdg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 97E66F4006A;
	Mon, 30 Nov 2026 09:26:48 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 09:26:48 -0500
X-ME-Sender: <xms:qIcNa39l3hMFNwXC8Dg8CPiFKMtfM1B4XDW4miMbL2wpbfARkC786g>
    <xme:qIcNa-gkhNNrU3-9AMG_pr9Ic7cO1lfO-IsoDmJzmH0ewmuJLugMKGHMCptFGqRf-
    jrDl-lizgU0BeF01YhhSt6ut0PoC6HXVo2a4qSFczZDcO6Jb2Lk-TQ>
X-ME-Proxy-Cause: dmFkZTGxT7kkqYthLkLkqCOlN8nGgseUKUVIRunAzneeDtHavffvYvcpHfX+Af9HOjfA0G
    BC9u9UJxfIesG14fholFCQ2tN2aqu8wfIRqPspXkJTCbaydDM0uRNknm+GeUMhqzZ7K5C7
    +oSRkEHJ/B7aR+LmE8NYIZU2H2PMGi+HrhKh9M9Ll2zUMKPcsBYC4sL6yAqiUMXRf+ybBc
    A8DwPXDU/w3yhXKL8OL8xEDM8bdI5io84LEr01KgaBHDyOrnK239NQH4lcPy45qiiG2C0m
    drqc/vY/LH1mx8/MnyG0RWCN0vltuzIb28svo5deqmZny9muARAPFzDpk93apcnmPJ27dh
    ywdrIIyCO+BfRMKyr2H+ceOn85jr0MEdrM7qL4G5PXpV/oWfDs3TeaOM9eTOlcezaArFB+
    TKPVwprCP6QUZUkbLfgS9JwtXzFEmnusKR5PNBv9AOuxgHXBVfob4f8MWE4ljaqCNZkWgY
    LJpHSalK98lak0hCWihZ+HJi8Rwghrdjr/hVYIvPC+RQ32nrUFvez5dwhAkvq0lg2T23Wj
    c5kwL+cXDuLFJLPUdv7OEXkUdjmeI3Gv1ZK4YOYXoOhvIr2KxL8wjgdZk4Alflug+027XB
    nmmFm5e7eaOMTETMGxzTTZaHC9XlHB6y1A2qOp5PzUQyzrA9hkDy4HFa+pvg
X-ME-Proxy: <xmx:qIcNa5fgW1HimZOk_gbkVOmV_pqyULzE0jV-47MS7BPtZzp80NKbwA>
    <xmx:qIcNazNI0g1-L8NIYZuMd_ERgGfuzN5XpDwDqCMBq7Q5WdiLJvDCQw>
    <xmx:qIcNa0vgLRtmSxirTENIgT6DY66t7CNGY7ii9IjMTi0TdY2XvM6zUA>
    <xmx:qIcNa0DC48szFU5eCiSC7oTl90gABWnFbC31eBus-8ZHomzog2n9Sg>
    <xmx:qIcNazYKnYoYtkXK1UzL8FxNA9pQp0Z6ofPc8DmtMZt1mzIbj2PJgQlA>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6E220780070; Mon, 30 Nov 2026 09:26:48 -0500 (EST)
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
X-ThreadId: AfM44J6VQxTB
Date: Mon, 30 Nov 2026 09:26:27 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Tim Menninger" <tmenninger@everpuredata.com>,
 "Anna Schumaker" <anna@kernel.org>, "Trond Myklebust" <trondmy@kernel.org>
Cc: ebadger@everpuredata.com, jcurley@everpuredata.com,
 linux-nfs@vger.kernel.org, slingappa@everpuredata.com, stable@vger.kernel.org
Message-Id: <9e2b9534-cac0-4d3e-9e86-fb1be03d2ce8@app.fastmail.com>
In-Reply-To: <20261123190823.1680365-1-tmenninger@everpuredata.com>
References: <20261123190823.1680365-1-tmenninger@everpuredata.com>
Subject: Re: [PATCH v2] xprtrdma: Retire the connection generation when a connect
 attempt fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, Nov 23, 2026, at 2:08 PM, Tim Menninger wrote:
> When a connect attempt fails, xprt_rdma_connect_worker() wakes the tasks
> waiting on the transport with the connect error. For errors such as
> -ECONNREFUSED, call_connect_status() can then call
> xprt_conditional_disconnect() with the task's rq_connect_cookie, which
> was copied from xprt->connect_cookie when the task started waiting for
> the connection.
>
> The failure path tears down the endpoint through
> rpcrdma_xprt_disconnect() without advancing connect_cookie, so that
> cookie still matches and the conditional disconnect requests an
> autoclose. If another task has already started the next connect attempt,
> that attempt holds XPRT_LOCKED and the close request sets XPRT_CLOSE_WAIT.
> When the attempt succeeds and releases the lock, the pending autoclose
> tears down the newly established connection.
>
> This was observed on 7.4-rc3 after restarting the NFS service on a pNFS
> data server reached over RDMA. Connect attempts made while the server
> was not yet listening were rejected, and the first connections that then
> succeeded were closed within a millisecond of being established.
>
> Advance connect_cookie once per connect attempt, whether it succeeds or
> fails, before waking its waiters, so that their conditional disconnects
> no longer match.
>
> Also wake pending tasks before releasing the connect lock. Otherwise, a
> task can capture the updated cookie and join the pending queue for the
> next attempt before the previous attempt's error is delivered.
>
> Fixes: f99fa50880f5 ("SUNRPC/xprtrdma: Fix reconnection locking")
> Cc: stable@vger.kernel.org
> Reviewed-by: Chuck Lever <cel@kernel.org>
> Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
> ---
> Changes in v2:
> - Advance connect_cookie in one place, just after
>   xprt_clear_connecting(), for every connect attempt (Chuck)
> - Add a comment explaining why pending tasks are woken before the
>   connect lock is released (Chuck)
> - Update the commit message to match

Reviewed-by: Chuck Lever <cel@kernel.org>


-- 
Chuck Lever
