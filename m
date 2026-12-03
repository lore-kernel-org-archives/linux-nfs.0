Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329703;
	b=f1t1+N7lgZjiwSIvINUS7ynp8CRCqWOLTo9MKGm7fiQkM6qEoH0u0XrXSUJwDFGYxYty
	 0T1D2+4GchsYpJgmuX7X4EYqiuYdtl5bLw8DnsQyp5a5gGLUDUjv1P4i9Fbc/yLTBwYjv
	 RWWYWoEp2hoF9JANJMyTadQPhl2snsuGI7GCjdE8vJBhKENuBqml9Jyz5GSHH/T3R4pbL
	 VMfqVarBfS37fYfr5jXoa/XD8OpN13aC4FwKFa38KQ1gCEHTKIW4C+hU8CC9yyqgpgS1y
	 KpUpsqPsHBIBuJ1uZgfHRaiaYPrylEDsLOjSoJtVQ37RsaidmBROM94LnXB9g33QOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YYKv4yQiGFVeIhui+zN2j3SXZsYjmgOq/v0e0D98VaA=;
	b=Hxh4KuHZQ8/AKdxpM+y13hv7sL4Bj5i1pPV0wgWtqEwVchkKfCaBxhhE6J+J+1/gEqIl
	 jMTvAEgsYtK/T+I93YLnoE/iZFbBiHaE5S6SYOsVqXJhtTV92LOtgi97qK/Z68KvvOz4e
	 VI0ZaRPeeZVdaOGqpcs4fwjbNk5D7+gJ3Vez2+QEoore2dAg4S3zYs83aFb3LCgnAiHUy
	 u7AhzpQtzKdy7HcKM3lGbsxr5n+KgpiEks+8ossPIFrcvhAHiao0YZWL7jHBP5dT8EzKc
	 H/dYhNmmg+PMqa8WtksXWZLm5f+IEeAWALil/3NdIVAwWCMs7KMCdOwutkK4mBRbSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of0g3jQD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD2B606A32C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 20:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of0g3jQD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84AE1F0092B;
	Thu,  3 Dec 2026 20:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329703;
	bh=YYKv4yQiGFVeIhui+zN2j3SXZsYjmgOq/v0e0D98VaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=of0g3jQDXin4DXxrqfWq8yOJj6HRk2r8uKx7XjPEOjU7YzQxvbiC5FYEkbFYLPZaE
	 0rT2mfouIetTK+ErqLtOIsR2j64Ey+8Jc1ONBVyicv9zYdMRsS5ymBHLVIRLl7ccww
	 YgaL7Ok4guIzwVW+RIUJvsy+GI8EoKbezZDPFNL9+kVQFtBtClKCTvWkx9OWtogNFE
	 5aAZaFze9cx/AYbwQ/K5itvqvNYMIsyXHzQfYF96YKEx/skGqQDUgrgBh24s4i4GCI
	 x3RCHEenDNSJGzss52wqqJVUhTpzSLR7s3CudXGPlczHoyKc8Tu5gS7FqJ7s0Fl7uO
	 zFpKB8xzTy/4A==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Jeff Layton <jlayton@kernel.org>
Cc: Marius Dinu <m95d@psihoexpert.ro>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFSD: parse fsloc and secinfo export options without CONFIG_NFSD_V4
Date: Thu,  3 Dec 2026 15:28:20 -0500
Message-ID: <179632969471.995013.8945125739056078756.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-nfsd-nov4-export-parse-v1-1-f470e22a8cfb@kernel.org>
References: <20261203-nfsd-nov4-export-parse-v1-1-f470e22a8cfb@kernel.org>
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

On Thu, 03 Dec 2026 12:30:57 -0500, Jeff Layton wrote:
> When CONFIG_NFSD_V4 is disabled, fsloc_parse() and secinfo_parse() are
> stubs that don't consume their arguments. mountd sends secinfo before
> uuid, so the parser stops at the secinfo list and the export never gets
> a uuid. nfsd then falls back to a dev-based fsid that mountd can't match
> on btrfs, and NFSv3 mounts fail with ESTALE.
> 
> Nothing in these parsers depends on NFSv4, so remove the stubs. Note
> that this means sec= options are now enforced on NFSv3-only servers.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: parse fsloc and secinfo export options without CONFIG_NFSD_V4
      commit: eb76c146d6facf9588b6c1da360e2db41cdda335

--
Chuck Lever

