Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065136;
	b=B7umhTX0ucZFJGtTW5WSTv9nFWAyBCoVjnq37q2yGHD/AtxjW+mCvhLv7n6oMQ1FoS2I
	 LkM1lBmi37c12g8hp/y/vnVmqoYWeVE66wR9BywCwJq1LVLDWJxTnNSC7BYxzLcbwWQML
	 +9D6fvA4vj0+vlIRHKdN/yAqKHiXQumfvaovacw7Jy55wNs7sLq5wQH6cpfXXeWhKHqyt
	 Kqi7g3/uRDhmyfS7EI26hgJlzWSy2WPCS4aX8yLZbNQUePkgyF3RfMG68vkCr488nliWo
	 GvzdU2sG3/PFtcGwnox/whtv+XbENRZ7Y8HKQq/7UhdBymuV0BTy6YbuIhaBAnnTKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3oWN+lzgZX8RJgnwfFT5k2ambEzh4bN0o5sU1lYLCiE=;
	b=otwmvgmXVyWcgQudrsC/ttMsl2Aavoa6v/v0VdyTrTFmTFf3kbi/5gyAjlBjAFM+1VJz
	 ZVLsZb3zFVIjqlvbZ8mKqVKZaTx+9UCtF5f9fGL8wJupt9109K5EjN3H/wDODk6A/W+EN
	 Wi9RicH+G+dxp8qn0UeTUIr3cWGzaEP6HMGpaAd0ZQdwFoLsHah2QoOVZJz/zK4fL0QVF
	 uKGs4hPr23gOu/u2Nuqd4Md2phshwL0QMF5eZdF7FAsHwvT7OECUYWbYnyhOLmLrXNhhu
	 8cqp8UeN0zPfZ8xJgAV69TqqFWeWqXf9e4fQz6ise6EObFdNKEZvHJhqTE8MT1TXYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Imwu9VUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3407606A325;
	Mon, 30 Nov 2026 18:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Imwu9VUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDAF1F00897;
	Mon, 30 Nov 2026 18:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065135;
	bh=3oWN+lzgZX8RJgnwfFT5k2ambEzh4bN0o5sU1lYLCiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Imwu9VUC9PA99prOI3uzCqTu+8gfj2POshenyfJHUQqjezMflpDIv2FYhKXO0wQ9r
	 X+XEA/FPDAN3vsAddC5ZhqAoWQd/+q2hsojAvFd378G6m834BSAsNfy1zWnjACec7d
	 L4ZfxkrmAckcUXTetKwcDahrwYOecm98bR/+iShub0dRLh2CHw4gkWjcL0eIu41Z3C
	 Ryq/fOnE8JSFr9vCnI+Kzt+wIsxYikifmHgj4BsfcjwK1l54zyEQcbmOmxUMDiUnxC
	 lRelWY1oOaygl9WkkvT9WBLwPtHrOGB2dzlErfHWVXR9LA3FDOWghg+/dExsiyHpnA
	 Ao8RLVY2FdPPg==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Hyunsol Mun <muumthf@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH] SUNRPC: make XDR_QUADLEN() overflow-safe
Date: Mon, 30 Nov 2026 13:58:51 -0500
Message-ID: <179606512378.2626950.14565901368079658376.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130083340.226981-1-muumthf@gmail.com>
References: <20261130083340.226981-1-muumthf@gmail.com>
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

On Mon, 30 Nov 2026 17:33:39 +0900, Hyunsol Mun wrote:
> XDR_QUADLEN() rounds a byte count up by adding three before dividing
> by four. On 32-bit systems, a length near UINT_MAX wraps the addition
> and can produce a zero word count. __xdr_inline_decode() then accepts
> the length without advancing the stream because its bounds checks
> operate on the wrapped result.
> 
> A malformed NFSv4 SETATTR request can supply UINT_MAX as the
> FATTR4_OWNER length. The zero word count bypasses the XDR bounds check,
> after which NFSD passes the original length to its name-to-ID mapper
> and attempts an oversized copy into a fixed-size stack buffer.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] SUNRPC: make XDR_QUADLEN() overflow-safe
      commit: f61d4acd903a15bff7302f4aaa056f4c43d74858

--
Chuck Lever

