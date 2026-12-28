Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471233;
	b=YLpfcAHDmScEVEX1FC2aIrOJBAbklYM/eRoVbT3G9p3d5sSSZfqlko+ME57EBb8XsBlW
	 UPaW9ZwBJ0Naq+ffA9q7TSL+vgAM2IjMGNrIkzrHtHADFFA4jUEoixPWMhzd8vW9jBnfq
	 kuP3DU+QG9DHlT/pWI/yDBGBun2LaGyZ9pjrIC8BdxuMz/ria2hH+tAQJ/iiM/6+ZikXu
	 /H31Xu3IeiMyH8I0vJnk3tuebQq3W31JhSXnPGuXzRVVyKdIOGRiCN4hVMQGWLSDayPy8
	 HXg8+0VJf2/ApUC8K53udt8apkML/hMW5g4Zy5uWAMNBVj5qNHwrCFhcJu9c9XHXpQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d4xhPf+fHGSZiBH1XXHGJqs+YIvOvqzT190P3UJn5NA=;
	b=iObSDW51twQIDVaCGQzVjB94EXT8VWgBqlvCWrjIPRWUIgbwnsEZwdGEzU3w2rQaubMh
	 FsB9EyVAaO7p2gLn55vzroyczgjXs8/WbVSY/mJxdyAUBjq1Ge8VDiaX0zTMxUoihiiDh
	 vjxHqxwDg2uE9Ycdc74YS3R+5Z1Czm3ml/hFwA+JLB+0abmMynj3QTQHNcX0rbCOrWxLv
	 wX3g8LroBMa/9Okt65AsyLdBMPNC+VJSQAvCj/OuZeq+y3oQFRFidnUswy6vVc6Xrpxrd
	 MzPQRErFIMpbzq45G2o2vx8LXsFTn6EmF1FpbFefU3Y5kGLflon2wxyZs8jX4++L5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKrWYWpp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB07606A31F;
	Mon, 28 Dec 2026 15:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKrWYWpp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0411F000DA;
	Mon, 28 Dec 2026 15:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798471232;
	bh=d4xhPf+fHGSZiBH1XXHGJqs+YIvOvqzT190P3UJn5NA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SKrWYWppwp4S269Av/+NR7rJxXuLGMqdMgkx4W0v83AcnzXECIf7ZQCx5lQDw0EuV
	 VfXS/qeGrx5/5b31uHa4ag5oF3KQ9iiNR7rgwvznrcTpESGCBnzwcX0quE1BbRBDPb
	 HddCyXiD9v0Iv4z10ZY7GNE1ykriVBNBufaJoZINHLLAKz5DKgSB0EepotitsmyIOI
	 HPNoreioL5eP0NrbZDcLRAYhQmAierY+rjhcTOnKYJwCDhArCBzv+U9wZX0xPO2yxA
	 BkvSYskuSb+OrighqWyJHTPt35zhZZjJWqa0goOpPgH4RBg+IJ8HsV8VkcBd7ssuDt
	 hOfHds1cLlDaw==
From: Chuck Lever <cel@kernel.org>
To: jlayton@kernel.org,
	trondmy@kernel.org,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	l1za0.sec@gmail.com
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	horms@kernel.org,
	yebin10@huawei.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Mon, 28 Dec 2026 10:20:28 -0500
Message-ID: <179847122082.2467742.11128369881139326318.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219044818.3929348-1-l1za0.sec@gmail.com>
References: <20261219044818.3929348-1-l1za0.sec@gmail.com>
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

On Sat, 19 Dec 2026 12:48:18 +0800, l1za0.sec@gmail.com wrote:
> When CONFIG_SYSCTL is disabled, register_sysctl() returns NULL even
> though no registration was attempted. Treating this as an allocation
> failure prevents the RPC/RDMA module from loading.
> 
> Only treat NULL as an error when sysctl is enabled. Always destroy the
> counters at cleanup, including when there is no sysctl table.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] svcrdma: allow initialization when sysctl is disabled
      commit: 52fde7f35ca8d2ff9eaa1da99c85a980cf736a08

--
Chuck Lever <cel@kernel.org>
