Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852422;
	b=JsE7z5clckNF6JcwgPwhGHPPQ5Vo3he1UwcebdQI9EOIn0Y6zCPb43J2Je2EixajH6yG
	 FqEYAAtf/vGoyTe0r8JLCnMy9F4rM4IHzwoQb+Ij8ackTv7aYmzb+8OsUXKJwYfY3G7S5
	 3Ht47Z5rjXxWOJuFisfXHxV545Art2NTiuPShWTMlBIz6ij1LLuRGtyh1V/bwPQPzFkJA
	 8rnGsMxRzJh+4VvRFSC4lKcMzp4DRJxQflLQR8sE5Ta9VzhAJ5vZuTU3XGcWQ/hOcsR4N
	 u5vl86KbqjkX0BAnM1AveU0fH8R/rj+A64GI+YeFZSP5vlsLRE5WWWgsxye9949mu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852422;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wob2cwsmwtNQ0UeWN+rnLo/40ZWIa+0tklECLU2DK1E=;
	b=x7INgTIvRUMXh6ZqjkIhG6jK7jjKWMKCWp5k6aNikubmsY/4WNm5gZjGpbVO1JRJLj2l
	 iTADDK/tXmTbx+6EZllonl517Or6s3PnIl1w1snPIMhasrKnBf/JS2EKnj/wn4yr6qzDE
	 2OtX/FeCugu0h0FcThDHmDDbmW8bCI4IiwsjARCLySNzWbhZW6w8wF5l3ZT+Svy8wseXD
	 9ykyR2uRVGdgb2A+BqYXDMciSAFQWN7uwisHJgywgudaVzXY8jt8huRVbjf+zHdGoKE/J
	 xhW3w9+V/9Yt6Pf6Txh4ButbCckkBywsnE19Mroqi5zTlIITJme+Rg7vE3zLvvH4mVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFkAIICX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81D4606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 21:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFkAIICX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DAAD1F00936
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 21:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852422;
	bh=wob2cwsmwtNQ0UeWN+rnLo/40ZWIa+0tklECLU2DK1E=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=cFkAIICXKQg11HKvZoOG9FKlDWdWzXIXNZnQoBcAW8s60eC/OtqErihrE2uZn3/sR
	 OlZ+9um68gBO2uYgdq3vMcnqBecmeXI8w8QJnNOyTWNi/6Hk7Bm6PddO1Xx62wN+uE
	 hx3Pa5qvECfjC2wGxlTLLaa1guip72YhcidcZEknO3xNFRGqTZs2/h+X6oR7t1P5rU
	 olcnz/b4tVCdEuV1m+6Nu01gY/mWGdNrMA75bE6c+O5oZRw7QHfiKfhJAFm3lTwYxk
	 0QGv946+cZCLReTYkwiHXssPo4iCDoHWmFpi9vw70qFpbBslV/h0cUcBpfsGGMIoew
	 lIERg3gUdBMXQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id A7F33F40068;
	Wed,  9 Dec 2026 16:40:21 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 16:40:21 -0500
X-ME-Sender: <xms:xcoZayZlm5PQN7k2jBrqFHzENBgUu_OHX8NnGEgtvQOMh7j6fl4w2Q>
    <xme:xcoZawMJoYQVamATnCSv-nvledP0raObk8EOyetD_hSP6H46t4lBRMAQfAvybCFut
    ASFh9KmrRMPxL1U5lY73GWoUkSt1zBrOAUS28Qm76GgDBCz7IXXPYvx>
X-ME-Proxy-Cause: dmFkZTFGdJIWkRUDI/tesTA4EsgyA7+FuLxr+Msdk5xRAVySWAFVzB3OLVu9sPQt1lJ5tg
    zOHqqiCbcBuF8an5dQrP9dUbEnep2uev1GcVWl7H6YFejHOtKsmXwueMP4o+c1MprPV9/e
    nW0n0yntrRe7BjLN3cMLyKZA97LV2bRJTncUt35fGq8ASrUeSiw5lk9T2J9IvndZwbsgL0
    XcOROvjBCl9jRVDxMVALd/jtg4wP8E2CjTalD9rrs9pwbRO00vYpc2MckeZDpPKy9wOHY7
    tY6kvv8IyqN0d/1POcAZFZUknx8n5pzxXGfzURFwN1lR46wqN/Z8DOoBAC+OV2S6otINY+
    zKxoSjClCtTX4g44tQIOV2dU5Vu6oi4N9okJqn0cjGfQNiXWGfKnmjzUSXZs0DEBHsR44V
    p+Mb7SfUqb3TbY3aLITrnkZBJu+emiZhZwAAsHTMZpdNuI6/FWfUu0EjCA3u8+Wck5XWu9
    p0YFQDMZkkDdRgEvN2TO45Lfa7N5ywotSJNrVpPMH/Tu4NZLE6tS/2OwLmig+arxfZIeS7
    fjkXZWOVW1Q+7mfEhslW910fa8Anu47vaTZLLj4LcsAmhuyeXSjOTEIlyoxpPG975h8EJX
    cbOv9fxwPd/Nqt2kxdyN54kOpOhK8z/b9UZLuflmTjbTRmgRbePUAnn2pneA
X-ME-Proxy: <xmx:xcoZa3CvwMGxTCMEqGgeNiFSXXZFUkmckud2sNo-UXtooqzFp9ch-g>
    <xmx:xcoZa7VgCVFd8ffAorbRlJwpd5o3iaE7274xfP9XZmi4ca_rh9d6ig>
    <xmx:xcoZa9AA_rfuhv179dR1n_I_zQQo-J4DKVXekgcNSmBkmM5mMngCSg>
    <xmx:xcoZa2-GN_rWNJWZxiXadzHe32rDOCKX_YMtcnE4HNthJkAq7pBPkQ>
    <xmx:xcoZa8EKqyTL7NfprfStz3AGGRPjI3ab8vXWJF2ptV3NTffN3CcOfalq>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 8BA73780070; Wed,  9 Dec 2026 16:40:21 -0500 (EST)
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
X-ThreadId: AANLVIANfCzk
Date: Wed, 09 Dec 2026 16:40:01 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Benjamin Coddington" <ben.coddington@hammerspace.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, linux-nfs@vger.kernel.org
Message-Id: <c28cf4eb-93c2-49f4-bf06-6a50c9228755@slotpi15m67>
In-Reply-To: <A3213402-4F9D-4330-B28C-D3E4B5275A2E@hammerspace.com>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
 <20261208-gss-seq-span-v1-2-9bf00a000368@kernel.org>
 <6BBC03A2-00F8-4148-A4C5-5CA9A6B60A43@hammerspace.com>
 <bcae1c2b-ca9a-48c1-864e-b1812007f593@app.fastmail.com>
 <A3213402-4F9D-4330-B28C-D3E4B5275A2E@hammerspace.com>
Subject: Re: [PATCH RFC 2/2] SUNRPC: Keep GSS requests inside the sequence window
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 4:13 PM, Benjamin Coddington wrote:
> When the oldest goes, gc_seq_lock is held and the number of free numbers
> is known, (new oldest + gc_win) - gc_seq, or the whole window if the
> list is empty. Waking that many with rpc_wake_up_next() in a loop wakes
> no more tasks than can get a number. A new Call that takes a number
> first only sends one woken task back to sleep. The case it misses is a
> woken task that exits without reserving (signalled): its number stays
> free until the next oldest goes, or until the sleepers' timers fire, so
> that's a delay, never a hang.

I looked at how many tasks that herd might hold.

The 4.2 million figure in the patch description does not include them.
That count is calls to gss_xmit_need_reencode(), one per transmission.
A woken task that finds the window still full sleeps again in
call_encode() and never reaches transmit.

I replayed a client trace taken without this patch through a model of
the gate: NFSv3, krb5p, nconnect=4, 330 seconds, 4.3 million Calls.
Each Call counts from its final sequence number, so the re-encode loop
that this patch removes does not inflate the window. The window would
have been full for 4 to 6 percent of number assignments, in 333 of the
347 seconds. The gate engages often!

When the window is full, the median count of Calls awaiting a reply is
38, and the oldest of them has waited about 8 ms. One slow reply holds
the oldest number while about 128 faster Calls complete around it. The
waiters are bounded by the Calls the workload keeps in flight, about 40
here, not by the slot tables. In this workload rpc_wake_up() wakes tens
of tasks per release. So not terrible.

Real world workloads will tell us whether there are scenarios where
that herd becomes a scaling issue. For now, this doesn't seem to be a
merge blocker.


-- 
Chuck Lever
