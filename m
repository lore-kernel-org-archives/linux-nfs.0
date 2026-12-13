Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181240;
	b=VKQmnGu5LjWLg02cnICHu26D7KzXD2dP4xjnsM/JVlkCa+kuTMoxpiO4oE8Li+CeMEDb
	 nmojeo+EUH/WedG4zTlschxqFghUh8/KHOTJmWOgWIGUbOar6jxU14tyz8StzXOU0/2vL
	 ZP/RQAQYwmPlqUdSwauDgvDtBtYsp3BUKKWegaZ4POCHhlTX2hRGqpOMMMGeLhshEGI3l
	 q5FpBS+OvpXyLGirFffh6AY01oUOdCXtFYiahcVrWirMcSGys4TlbXixInsRxKezlh7MB
	 xAEOZzFnXmNYCVeuUeqaUMEkWbR5/AszABztjE2IpbmxU6zG9a+TXCMMxvvl5YR9f+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jcriWT7vjqX4B7A+8DrSJMGOQQ0kkBUnBtTXpB251dY=;
	b=rdH8LK08NBCnXmGnskPYkiI7T6hC4wwZQAtC0B+kgpvHHHAbKRkxPQaobhyH8e5xNQBe
	 RIGkTwvIQVJ68aY19KYaR5AGezDel9wYb+lsWy3YABK32rn8+GxAUoQMGZdv/EYyo/xDZ
	 ZawmW/xMDueMigTlLPaaflWG1dAWc5HGQwT4VqlA7lYyTJLNlAe6NEdqulJ8GehOl2uWz
	 iMPpOdAmrnu6CNOmYnuBbCrOnHAidvZcmNBXa147yyHN0rBps07RWZv7GNnpiUvVIYWJL
	 wzWxgmWDR4L2WtP65BSA5FcDf4OjEpsWbrbELQEmm6rL8OItXz9LMvGCJ0uxBl4q1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lxg/QNHr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE76C606A31D;
	Sun, 13 Dec 2026 17:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxg/QNHr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21C61F01563;
	Sun, 13 Dec 2026 17:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181240;
	bh=jcriWT7vjqX4B7A+8DrSJMGOQQ0kkBUnBtTXpB251dY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lxg/QNHr8tu1z8Sg1tsseOsa4thA5IzaXHDkkLWlpIdv3sOvri1Fjolg2RHabgZYl
	 24TmWqhGrHj7cbjg+7XWIZGLg+8KCVEQflI3AzUgpdc4cKGR4kpGRZUFazs5dfPlzp
	 qcJ2HBgNdbuANVY4/jpmFbx2MZusq2FboNomZOna60zFB82A5VCrt3eYUY279SBS8z
	 u9PUGUEoXxvmRfoEPf7qFfKLCi0nDqUvWc7m5ANRQ4SJCz85YbIwtEDQ5DUGzIlWIk
	 8oCHzZK6mUUOYNEntka3Zh+gNrlaHIFgv7HVSd0FU7QOrG2QVqmMBJQFkRUhmp7mwi
	 yEc/0C7gof/cA==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Andrew Stellman <bugs@stellman-greene.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: Re: [PATCH nfsd-next] SUNRPC: Consume the integrity header on deferred GSS Calls
Date: Sun, 13 Dec 2026 12:00:36 -0500
Message-ID: <179718118794.83750.6558944634470221504.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213141321.97279-1-bugs@stellman-greene.com>
References: <20261213141321.97279-1-bugs@stellman-greene.com>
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

On Sun, 13 Dec 2026 09:13:21 -0500, Andrew Stellman wrote:
> Commit 2192a56b0686 ("SUNRPC: Copy the deferred RPC Call from the head
> buffer") changed deferred RPC Calls to replay from the beginning of the
> Call. When svcauth_gss_unwrap_integ() returns early on replay, it leaves
> the integrity length and sequence number undecoded, so the NFS argument
> decoder starts at the length word. Decode both words on replay and fail
> the Call if the sequence number doesn't match.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] SUNRPC: Consume the integrity header on deferred GSS Calls
      commit: af10466d5ad65b2db6a0b4c6d7a6fa33e30dca92

--
Chuck Lever <cel@kernel.org>
