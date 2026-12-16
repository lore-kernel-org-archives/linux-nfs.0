Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461664;
	b=0xjEA3ScuuI8YQB3lgK5QTZTtGVkngzgRW4QgcqVdaFbuKMrF5trtLTnny/HoAvnN8BX
	 XwWeYcS23Y4iUR6mUUqRSpB7aaZkpZMrBPRNNoFmdsgIJ/bWV/7MZvZhfLJ54SFk7oa5h
	 GOhlD2oYQoR84XPYxVwNco6NFFgSLYuq5SKXd2u6Mp2fD7a7xRpCsVkfEM93b/kTDsXt0
	 fQXLwIsmPYOlXhWCn2urKGkSSkGcLAHnr9ygQbjHV4wBRi1JKucLQr8oa7uIh74oy2bKu
	 U9l/DN9fNodrXm2xvnaYk5nkbFVqpONuIBVGl0QDiUvWww33uNxUP/WV5UUFNbZVkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461664;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=NR58mFCOszhPJF3AhjRx9rV6+ije6thuJ4IrELJcaEk=;
	b=qouTE5zjWzVMqPTQP5lDMoC32TdlOvYhvplfmzablwN4uMFfIpMMLAuIUWlmCFUULoNL
	 bSakb88v3sIi/It3AB7aNMnWXHuQ3Lnu5HEBlZOwU9Y0KVouopmPt3YV+NsQ9ToiRLVjh
	 m1xlHvrnqN9QZ9VJIpOOo5cnazZZOshbSo9WWAdKhimuDSvO8s1AUHsWrrtk5vqQGxUiV
	 EydboV7xxamZZecULK0VFzY3Eo5jSEaORA3w45uzYiFmmMUQDqPYHZX4liflg4pOhRDfv
	 ZxQmPTlt1NpkksNSCt8noMXE3x3AWngy7sFhkj84e+SsXfwAoo3zee3z4G3hEXsfN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GGR/cLu1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD84606A31D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 22:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGR/cLu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6AB1F01562;
	Wed, 16 Dec 2026 22:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461663;
	bh=NR58mFCOszhPJF3AhjRx9rV6+ije6thuJ4IrELJcaEk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GGR/cLu1O8LcDpCnASEEPothoxxjaI7AkdLx2eoWogf6Au0HXk61DLBIkkogla9k/
	 49yGEf/3al9UeOdwpumSPKHEtpQdfyI7WXD1sVE+yxDQIyvyT/HXUtS3C630mAQO0A
	 GaqH2U/7BP5aDtFHjxhTvxGfibT3eqCTuVh13AS9hNQXTqXmL0DA1zhX8q0yHorRNO
	 qxR4DdLXCWhqVLqNgETmKnCuPNU9DI+rOoujj1ZP5Tpk1HS/3oE9sfjEJaPolYavRv
	 6NARn5xTLqMfzdJy3ISCZczeaiqvaz+2IsKPy+8NOxbS/9dwsTxGUh6XwXNPBlwW2u
	 1uHAm5mNOeLiQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id D7B5FF40066;
	Wed, 16 Dec 2026 17:54:22 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 17:54:22 -0500
X-ME-Sender: <xms:nhYjaxlBz77i8D1-N1vs0dqAKmUUBFiuxYcATYXMbv-H2tasLp4gEQ>
    <xme:nhYja3oBVv8NQxn7IkosA5luLYMNxoMM5sB59NnNAk0kS5jG8XNgFM9NEE744wQLr
    bzosDoYvuMwSe_t0yZdUhUcq3mxpLpEwye55CDTlLzfg0zgy5vjUtbR>
X-ME-Proxy-Cause: dmFkZTGGhukmVtVWLOlLgdrTDArOzZtt73zX7G9hzu1GjKsB44SnxgIJbhnQFe7e743xOD
    8F4D7pq+TVqSrwIHXX3AK4Wa9Af+jMwDeKqI9wTNKIwzcTzlFvnut+VP72jxybLD7uq1hW
    OuYF8cXNpIOSAwYAXva269NeTKuBOhIjoAjANlv8CW7UrSkDD5J79ZgJLD4yYmcZ9DZZ2n
    LaANFe/OXS0ueYmoGFHNUoVdAfjC/HcnJXlMI7nLI64RyLNRXTtPZgtBX4jphBnztkRcxn
    Jlp3f8sR5uL0kOEjjIbLAo2j3ANm5+E5g9UK96O2S5K6sKLLKPFoYOIrWBNW25SoECwKtr
    pHzHTjMZLruskXQt2YVhwcsT3yTeJJqvgGWPyz4xWGlVmkQq6TNKSv3ihthNHXHu6Gf3AJ
    5lgGFvDUrx7UG8eOZ80PP/iikrQpBQj38EacgEJzC8YZDcYlgeVwUyvJR8E36yeci8Y8wu
    zaFreBesj3rIwE6asWQ1BjNmbu1IgG+rkro8gYgYD5Wx8A1AOO9f/tWGfZEWTqVNeidVS5
    1IJFPqzLxfvIRJ85JDsNRo5HwSTLd8wfpIYotzdTLSB1rhJnrtqOpZDCUSINMQfZLpHO/K
    +IVl5rol/wnDAvWiBglLXS+wMMZtfr0Iw6Y9gKz9TXlSuKaIVphtXuI66lig
X-ME-Proxy: <xmx:nhYja6m7zYCE09GIWJ134Vn_a2_knXbEo5rVtUphi0RbUXvcORITkw>
    <xmx:nhYja-ajyrOtHGQ_LUrM-L4Rn0aCCWALhZoF4D0KCm0fupzJo5ZFtA>
    <xmx:nhYja9GlNpxGuW2zHrvd9ZAhz41SNnR6EgvxJtFJr0Swcv1gAFdrCA>
    <xmx:nhYja1ZhX-f-oUlEZ0zfB25npf41meGYvTfB_eEkhNf2t6qFOjRgaw>
    <xmx:nhYja5yNdeAy43OBrcQAEFp0AqlChs_sJuuQXhuf-pvh6dbH9LTOvgvL>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BC290780070; Wed, 16 Dec 2026 17:54:22 -0500 (EST)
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
X-ThreadId: ApsLlQ8WY3tV
Date: Wed, 16 Dec 2026 17:54:02 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <faba11b8-23ae-4258-b91f-abb742e77580@slotpi15m67>
In-Reply-To: <20261216-delegts-wt-v1-4-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
 <20261216-delegts-wt-v1-4-8651807cda2b@kernel.org>
Subject: Re: [PATCH 4/7] nfsd: publish complete CB_GETATTR samples by generation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Jeff Layton wrote:
> @@ -1443,6 +1444,9 @@ static void nfsd41_destroy_cb(struct nfsd4_callback *cb)
>
>  	trace_nfsd_cb_destroy(clp, cb);
>  	nfsd41_cb_release_slot(cb);
> +	/* Before RUNNING is cleared, so the next run can't start yet */
> +	if (cb->cb_ops && cb->cb_ops->finalize)
> +		cb->cb_ops->finalize(cb);

Is ->finalize needed? nfsd4_cb_getattr_wait() already fails when
ncf_done_seq < seq, so publishing only successful results looks
sufficient, and would also keep a later failure from replacing a
good sample that a waiter has not read yet.


> @@ -3788,23 +3820,29 @@ nfsd4_cb_getattr_done(struct nfsd4_callback *cb, struct rpc_task *task)
[ ... ]
> +		/*
> +		 * A requeued attempt has no reply yet, only a cleared
> +		 * tk_status. Its resend, or ->finalize, publishes.
> +		 */
> +		if (!test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
> +			nfsd4_cb_getattr_publish(ncf, task->tk_status);

IIUC ->done sees NFSD4_CALLBACK_REQUEUE set only for an NFSv4.0 client,
and nfs4_open_delegation() never gives an NFSv4.0 client a write
delegation. This check might be removable.


> +static bool nfs4_cb_getattr(struct nfs4_delegation *dp, u64 *seq)
[ ... ]
> +	spin_lock(&nn->deleg_lock);
> +	spin_lock(&fp->fi_lock);
> +	hashed = delegation_hashed(dp);

Sashiko asked whether deleg_lock is needed here, and I don't think it
is. unhash_delegation_locked() removes dl_perfile under fi_lock, so
checking delegation_hashed() and calling nfsd4_run_cb() under fi_lock
alone already orders the callback ahead of the drain in
__destroy_client().


> @@ -11037,12 +11142,12 @@ nfsd4_deleg_getattr_conflict(struct svc_rqst *rqstp, struct dentry *dentry,
[ ... ]
> -		ncf->ncf_cur_fsize = ncf->ncf_cb_fsize;
> +		ncf->ncf_cur_fsize = cb->size;

ncf_cur_fsize is still shared between waiters, so a waiter delayed just
before this store can overwrite the size from a newer callback with its
own older sample, and another GETATTR then returns the older size with a
new change attribute. Can each waiter pass its cb->size to its own
encoder instead?


-- 
Chuck Lever
