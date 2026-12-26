Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302884;
	b=pOyExsNHeZoFbh3b2oVbg3I1dCo/GQ4IQNcA2Xm1nreqigWRWxPbpAQYhFuTA0NfiUcG
	 9fozdqWqxVxHE8a7q0wm2fSKDkjxTgvjAvWEnfEZZr3jXvdzN54o/QaEC25HesdieZtDD
	 BFtWNLRNn8bF4gkI7nHfwozktZWmeKVIQQdwZF0dgek9mA4jPpH/Km3Tp3d2cFzyzyI0W
	 hrgF4nlN+sZJa4dBHzAb0/CHTFTQY2x6wCwaPmu6YSfv64hbrFLwR9NxTSuhUZhIPQAH6
	 GzPyXk9rW38wSn+BfdKsSXHQaRk2HFrOvppg8x08CUMn7BwHRdKifrYbvvcxvh6tUoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sBl2OZgIk30NJPpcuwSe6fpqFBk+WHxyyPM3gC4sfrw=;
	b=oJPo8NJa7bNLG6LdGtiDRgYpoVRGS0/Tw4nVivVJfJMpvQPTSmWF7x6hKWq6YXbOxw0W
	 aya+y8PWM+MTtLccqUSlFYGindRz2mBlDcYzmEdlxvzpU+seTkEqkeyATEr2jCnKqd/Al
	 4+KGciE5HdyxximmqkkgxymEeVOucl9BUnIFcZe8+22QUvucmHBGz4RLvmTRzdBxV5W6j
	 O0CpVRroNkOcl0oZ+nul/8aqhL+Qtoax1qJe8KLRbItj71TBCHD8CKIcUsf/M7MQpYPR/
	 eDz9VzCgoQO8lSYbkv12pl/Ce9g6LTcTQlID+ftOsI3Tq3lrCQ3TPo6YNVC+EgHz1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jag3xJHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ADC606A31A;
	Sat, 26 Dec 2026 16:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jag3xJHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FEFA1F000DA;
	Sat, 26 Dec 2026 16:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798302884;
	bh=sBl2OZgIk30NJPpcuwSe6fpqFBk+WHxyyPM3gC4sfrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jag3xJHOwGWc1jWn2h0Ifm6REDMaDhkzj7ZPDHsuyt7ZCaKKlT/DtXfPOEYZBb9yC
	 1kEycItKUvwpc7PMOGDkXRyksIakU2FeoKxmARdFcurMGsjq35nIjN939DUieqN8lG
	 RUkd4d/J4ZiaYW+7L5LQinupZx3rECgITyaLy6K70NHpz3evW1D5wK5+v0Egd6EKRO
	 k7sYxQkjsQ3C/N7zI/alfl6j6Owpt0mYi/bdjLBg3jRCYAeWWPwIj/VhAPx5PPwO/T
	 cCfuEPblzjA3PgHZcKI5d85oAbuNS2ZQBgLqbUA8CeyVU3l8ylSKWfWVHFdAvrzwXG
	 COnSFNWW9HV4Q==
From: Chuck Lever <cel@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	James Sawyer <james@jamessawyer.co.uk>
Cc: linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH v3] SUNRPC: hash auth.unix.ip entries with a keyed hash of the whole address
Date: Sat, 26 Dec 2026 11:34:39 -0500
Message-ID: <179830287455.1917432.1999335371739369882.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225-sunrpc-ipmap-siphash-v3-1-f3fc9794ef16@jamessawyer.co.uk>
References: <20261225-sunrpc-ipmap-siphash-v3-1-f3fc9794ef16@jamessawyer.co.uk>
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

On Fri, 25 Dec 2026 17:35:03 +0000, James Sawyer wrote:
> hash_ip6() is hash_32(ipv6_addr_hash(ip), IP_HASHBITS). ipv6_addr_hash()
> XOR-folds the four words of the address and hash_32() has no key, so a
> client that owns a /64 can pick source addresses with the same fold and
> put every one of them in the same one of the 256 buckets.
> 
> Entries are created for any client address that sends an RPC with a
> non-zero procedure, before export permission is known: rpc.mountd
> answers "no domain" and the negative entry stays for its ttl, 30
> minutes by default. Every lookup of a new address walks the bucket,
> and insertion walks it again under the cache-wide hash_lock.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] SUNRPC: hash auth.unix.ip entries with a keyed hash of the whole address
      commit: 2c3a1a8ee630a7bde7587b05a84ce955324b1406

--
Chuck Lever <cel@kernel.org>
