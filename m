Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457033;
	b=ubaWrvPs9BFM422IJb4EBT8u4jBVJhO8I1NCthrS9d68eC14aE1hOFMMQJek8ugOxI9L
	 Y/6Pu7dSJ26gxrMgfZHoKCpFnpwF6WtGBKvZKE8XgKTPl8cMVdP2NoUA7xJyfDAdixk1O
	 w4f5TOCRPu7akCpswMXSK6vwS+SaX05/lHBW/yj1vNmZsD2ErH3nLHJ9YkNTqurstiwiM
	 6/eBtVAoWvaLmHSvPf4tb9cr+py6IvysOydeNgF9zKlD2oQ0dn32txyCPJ0vbk62z87zS
	 pDdBcvAtQrKvbMJC+1vR9Pbf6ms8fqtsM7NRQIRK+nNBuS7Qw71pXVEXxlfgBkuDdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4UeEFIyn0WCgwUzK4jSBoWtZQBPF4H0jF4eq0YvDrI=;
	b=uatgbjr8QcrG841GId3sayI9p/9PDZyvwSye8CX7P+uaxz98mGzl/JvhkRcDgEEVi1o2
	 WbZ2TaBHHBPW4yTGiA0yVkA0avld9zsYub23jHhHs8k7rlOATB3vs5G7FOK1QfMIy4fRH
	 E7M5etZ1o0JqIuz0uHWSZELuBTVwk478D4VPyhP79m2342gZ0oaBkYiBkMmGvJ28+HDca
	 SXBsNIFFawAT5Y+krnrVDwqq0I7e4aZc28ZIqR4xtA1WMe0t4w5p2P0koaMLuT9rHvp06
	 G3bDKfnEizY2cbSHAgYszdeiN3f7RTUyT2tLI7/UcIG/tx7g2kkM3MLFmCtq+NEzh9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQZjQVSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A871D606A322;
	Wed, 16 Dec 2026 21:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQZjQVSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC9F1F00936;
	Wed, 16 Dec 2026 21:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457033;
	bh=w4UeEFIyn0WCgwUzK4jSBoWtZQBPF4H0jF4eq0YvDrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KQZjQVSMn6KM6XXoOCavVviRvupa5k/Z1GMeUKx8nFTdzd5GqyR7Xb1byzzH6AkX0
	 4Vj8jyGrdgNiyNBTaoi9NOONNP9WOt9AXcHYJCdImCmGtyaqdy7P8RHhi+jTq8UX+k
	 VDFf8Bm5RxagtbOx89oueng5x2CkeD8ypbdjUdh/NOtVQoVk32KNH21p9uz7C968U/
	 xfoB56qCOPv//K0CEVfv29f2oBoFKbRF0rMxi/OYOwVS2sgCkJHwiK8eGOauhYBzJO
	 tAsZx8i4yAE5lBuqnOUkK4XCq949V+hEAWGIyoQ1EI9CNMJiuhi7s8aAJfLm+JySqr
	 BWPd7GNI3hFbA==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Josef Bacik <josef@bacik.io>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nfsd: don't trace the raw value of a kuid_t
Date: Wed, 16 Dec 2026 16:37:09 -0500
Message-ID: <179745702320.125630.13051602254155626286.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215-b4-nfsd-trace-ids-v1-1-d70bcd5d3ceb@bacik.io>
References: <20261215-b4-nfsd-trace-ids-v1-1-d70bcd5d3ceb@bacik.io>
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

On Wed, 16 Dec 2026 15:18:11 -0500, Josef Bacik wrote:
> The nfsd_vfs_setattr tracepoint has the raw values of a kuid_t and a
> kgid_t, which only happen to be the ids in the initial user namespace.
> 
> Use from_kuid() and from_kgid() instead.  No functional change.

Applied to nfsd-testing, thanks!

[1/1] nfsd: don't trace the raw value of a kuid_t
      commit: 281d767b38d587a7429712ba87c64e60c137d7cf

--
Chuck Lever <cel@kernel.org>
