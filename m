Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226087;
	b=OyzAUQ5aL01LhEMbba92maJRYUjxD8uLsGlxUJq3R7bNla2a+e7gzui/lHPSKC+iiCXK
	 6m/bzonPLlvlr5zfFKCUnuTDHqNRWhZ/8wqQtySzKiUUPPg5x7KU+a+NF+fndszCO6BeP
	 mSj+ECxycfCuDVVOrUytbIaVqCm5jKtuZZccBmnQBbpiLG/LozINUk65gDffraPdI2E61
	 17lMPbh5E3NI3BNc0njF8GW7RU5/fqm3Xzgk5O/AZHkpavb5t62xmyDhQOiLLXNpXkl5r
	 BViHoiYtI14UAS8Z9BgvTOD6nJ/dVL4AvAqW7gMIheDHoPdEaShOcm8J2KSeG/8DZnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IUdpEfrl3t0WsLC9NsNEN6sZG9UDvvhqO1ZgzlwtQv4=;
	b=Evo/xmLqRvS7pBvfbty/fCuppC2UPK9Jor9wl7MZs2f25jHpOfRTH1FHkn3rhJM0AU6i
	 iPKhfZvYN7ksE3zCTu0rIjI15RDx1+ZTAdrWsIhiFqKocb0SF7zq6YgcRD20v3EUvRFUP
	 PbSXxT/qquX2fZ9IcNsKVpUdnjO5mP9Rya9/BvElVaL2tmxY1KNVBnCVJKJflvpyQczGY
	 U9tctkbz7PUEEGsymaRCyG6vKPAHXAeUQhXIKdR2ZgKP0Gm/JTR87sOKPiOWMR4sbmaCK
	 EKeJJ6IeagS91gZNbSTISovCab3KiVqxxoB+CXoNR3lzUtJmcxF7BiAClGgTPv6Uebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxxTGwIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589D9606A33A;
	Wed,  2 Dec 2026 15:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxxTGwIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6261F00896;
	Wed,  2 Dec 2026 15:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226086;
	bh=IUdpEfrl3t0WsLC9NsNEN6sZG9UDvvhqO1ZgzlwtQv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HxxTGwIbjGWGydjj1DIWxqaX/wffs2tbwVJf5FmULhLAsy43tnglrGZP5ekcfa4wL
	 vk6YOgki8bstRedLVOOj378jsKwDUH50UwrymmhZPqzVzpLX9R8ai0L5Ea/2lyhs5R
	 LPyfVgN3YjNZnRWs8riZALiNLz4UR+lwIisDa1uyAFbezHB/YCqBmdycqVQXLSlPXw
	 qY2AuxZ7QPX9eiLfG6rwOPuQQ3iUwIed44EXEVNnnRWKq60kKOuzEU3I7o6zcn4yMK
	 L36Sst9/+ToQofcZz2AMxpuRH1w4b+xuVYIHhTv/gyAk4Q18X0nZdRW7KeeNhSRFug
	 haLRZND+OXsog==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Jiwoong Wi <dwdnlzj@gmail.com>
Cc: linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH v3 1/2] nfsd: reject LAYOUTGET on non-regular files
Date: Wed,  2 Dec 2026 10:41:22 -0500
Message-ID: <179622607711.129425.16694950599443908503.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201163315.15426-1-dwdnlzj@gmail.com>
References: <20261201163315.15426-1-dwdnlzj@gmail.com>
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

On Wed, 02 Dec 2026 01:33:14 +0900, Jiwoong Wi wrote:
> LAYOUTGET expects the current filehandle to identify a regular file, but
> nfsd4_layoutget() passes a zero type to fh_verify(). A client can obtain
> a directory delegation via GET_DIR_DELEGATION and use its stateid with
> the matching directory filehandle. This passes the filehandle match in
> nfsd4_preprocess_layout_stateid(), allowing an RW block layout for the
> directory.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/2] nfsd: reject LAYOUTGET on non-regular files
      commit: 982c4fd3da55a0164fdb97f4f70ad90af6077a25
[2/2] nfsd: reject LAYOUTCOMMIT on non-regular files
      commit: b2daead2d7c04ad2dd2fc0ad06a130925bb18fcb

--
Chuck Lever

