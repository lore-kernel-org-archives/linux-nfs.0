Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881509;
	b=vXmdaAmh9cv94QmVpgx176rxhNOIBVCOlqY/dBzaT6GeJKVo323m79VyR6RwaNxDcI/1
	 WA0WlAPkyMnti+q6lGcbEnvOOP6nfXl7rwcSI3TJmQmBFIwcaqSkVetYmH0x6rDvej0rN
	 oJKPCobS6rQMOJzPc9fiwcLs4wJj1hA9i3YuLPVKDCQekZ/PPu0qKULywghQMhrdw1XPF
	 wmhiqW90hAUSrzkYdVKYnD65LMfeUL0/SjpDjJKc2Mq0SigcD1w3RdeylWXQ267Etk1z0
	 L7SOdQ5BW5ZUU/xpF2Z7NMWV1oS9+z890ehZndgX0RVx4NL+gebr2kiudf+7JiL5aSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881509;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dn7KGa8IyrsPUTsJq3jxVGwrsXr7F+uMFxRgI47kD7M=;
	b=zKha1wdVXsxhfJ3PvUwPqra48g4gzziax+5vfaWVAV50JlxX5+br9ukr3Z6+5hlejsin
	 HmWKah4jjR+eVfAh5rb2GcpQw9Sa5UInpm11jGchRESPuaycEcb6Hs2sF2NjFqQ3Ealuk
	 3KCB/IV0eVPxAdz9KU3dCQO60bL31Hv3Fdo1q2lW9yxy9rLft3RohklQWnCSLpljR+l5M
	 NbcF67qZqRdPorbPXKOfg72EcfPlNTxsmnWRWOigHOIjZQHF8pDdn4jxHcyFunsDXPHvt
	 QdL0VNPX46PU82gONVhD6PofniMpPFJX2EvkF80rQ8YNmV474FR2PYumtELsnzEX+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=cYStD3Fv;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD7D606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 21 Dec 2026 19:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=cYStD3Fv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797881508;
  bh=Dn7KGa8IyrsPUTsJq3jxVGwrsXr7F+uMFxRgI47kD7M=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=cYStD3Fvkqeo3z8Si3O15TsuLYlqNOXPbtKL268ntWa6+DCbVOeR+rZShZBoh2hWV
  YHzW0/8CCKSJE+9ijuRVb4d/5zHPbmuYP8qdRLyjg6j1xuzobiyFaQyUthRZY2KQx5
  f4rVaa1AKg0VtAT/t4IxTUmWTF7iuK+5Kh3VKVsyX3mrONmnuiayPu/UXyVUyIulaf
  2S+SkpJ/BwGRU4+JhowAgBPqf4mc1UV7BVRqeQTDmJeCBP9M6dCcPfUXHBW8vgJlOm
  JNJkvn+oZZGI5u2aUirHoshCEuEi2PzGEDIj+A2saeloQy0cXEc5BVsJ4UAKo7Z1JI
  kOh8DmRFBnTfA==
From: Eric Hagberg <ehagberg@janestreet.com>
To: Benjamin Coddington <bcodding@hammerspace.com>
Cc: Trond Myklebust <trondmy@kernel.org>,
 	Anna Schumaker <anna@kernel.org>,
 	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFS: Don't cut the first readdir pass short after a cache fill
Date: Mon, 21 Dec 2026 14:31:48 -0500
Message-ID: <20261221193148.2736722-1-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261221173206.2438935-1-ehagberg@janestreet.com>
References: <20261221173206.2438935-1-ehagberg@janestreet.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Adding Ben at his current address; the redhat.com one bounced.

The patch is here:
https://lore.kernel.org/linux-nfs/20261221173206.2438935-1-ehagberg@janestreet.com/

