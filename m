Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181198;
	b=skH5LtvW0i4kDTk3yCRrIzjbQXCOmmei8uTDKpPBXWzaITbaZztdKvLmck1UUcKkfeBq
	 4/NoFjtYZIh7xgGHZH73xxu+yrverJDX2T3BQoBn1/NofNAU+YWhObChs+R9FoxWy606t
	 MZMcFxFRrit08p636oZpX4R8KBh9E9RoXmk7/A3RV8505YDEO2UiL74cnsdMAt5iW6146
	 +v/Vr6oarIv6kPzMJe9l/8ibunylf5IhvZmmVov2oubAOxea6bbQS16zS/PSTJBicAAu3
	 dtuGFLR6Anc5Cq1N8nmHZ8ovusKuk4+NlqY+IE3j6bOhctgveOL6JPqw1nTs+6YUCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iqvDYnTYrMkdikpVTJRYqih3Cb0nSx0GA/EKa9lFh/8=;
	b=uVsKnalbS/bnprV2+WXbHB7NNsKS31eFbXLfmWnYe201O+z/kCcp1SHV+JcBZxhFBsB1
	 vlrNpNB5fZ14cH+7ij0mKzRilI/i/FKrIxk54DXdOct6ksOEaAbD5zJnAWHM4QNnLMsOa
	 lZpZLAU2yQdiNzqgJnhldimvZXzftqTj0RkNTq4AT+vnU8hcUpBiy2GHQf6xI46xw692V
	 Xk2J2381SWFo5k9bcnWiG7X45vJzEV0ao1eiAU5YnkhOS2e8VmI3HEvjASG0UFiLGAVAv
	 vh/nGynnHRZ3tgm9PU+kzQkz1NyyHp1EX7sQFTPSTWF/iJeM6DMHwNHKPVNzCY3cTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1mAZjFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2840606A330
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 16:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1mAZjFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFCC1F01562;
	Sun, 13 Dec 2026 16:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181198;
	bh=iqvDYnTYrMkdikpVTJRYqih3Cb0nSx0GA/EKa9lFh/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1mAZjFpNYEtDbWMD/RtIg1tM0HpmlnsqKhdB7S1ooC/9AQxJsiI8sFv6AjixAmc+
	 M6OMQeiOaUAG5T0+rkCyHOutCGOOsg1T6NyG5ZKowVeIAoukBLNtEryjTml/kMxgg2
	 5OC45p8sgfOI4vYM+DIQ59DxQ7mzqMQds3x1D2p2WEUXF+LrTukhD8yilxq5rBKP2e
	 v1k4+rKeIXUaX9nyNEaS5EW4VkrBDSzVP4ECxHad3ILJp7ShOyTW+En9kRpr5Zgc+z
	 x2IVl7gV+ib81zxu/ia1J0SwXk8P0dz7ASMcZ+uIbaWg7JREVv2RPnK/9yDDzSDmO8
	 g9YUWMjzrff5A==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Achilles Gaikwad <achillesgaikwad@gmail.com>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFSD: Don't pass pr_ops status codes to nfserrno()
Date: Sun, 13 Dec 2026 11:59:54 -0500
Message-ID: <179718118792.83750.121819663259370341.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212235354.30385-1-achillesgaikwad@gmail.com>
References: <20261212235354.30385-1-achillesgaikwad@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026 18:53:54 -0500, Achilles Gaikwad wrote:
> ops->pr_register() and ops->pr_reserve() return zero on success, a
> negative errno on local errors (such as -ENOTTY from dm_call_pr()),
> or a positive enum pr_status code (such as PR_STS_IOERR).
> 
> Commit 8c6aabd1c72b ("nfsd/blocklayout: use ->get_unique_id instead of
> sending SCSI commands") refactored nfsd4_block_get_device_info_scsi()
> to jump to out_free_dev and return ret directly instead of -EINVAL.
> nfsd4_scsi_proc_getdeviceinfo() passes that return value straight to
> nfserrno(), which triggers a warning on positive PR_STS_* values or
> unmapped errnos such as -ENOTTY:
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Don't pass pr_ops status codes to nfserrno()
      commit: 305b38831e512a804165605822b6489bc161e531

--
Chuck Lever <cel@kernel.org>
