Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316172;
	b=s7JuIfjoTA15ikeQvh6zxaC2MwHNNpI4yBZSG1CKQZhQVIH88TAGQIHe2PR0+J/SrurI
	 Yn8KI5UOyHGm4tkqVZxXiLHrc10+l0oFMIUaBYDgBVaWs8CRqGxydmHh0qDY90fxkofQ0
	 wNUzdu4p+jhgUvM1ADyMMM3iWA2pGKFXMCDl9p5qROMTQUougy31kHwkwpFpZ+cGjARje
	 MGujBbrPXMPAebZ1bh+cgwuzLb8/Sr6iTUQaEeuAXrx9C6jALGgP9BZOZITQKxTZOAXtO
	 /19PNSK4VYVP7iLQw62E2MsdyslAvLS2HEE1Blxe+lotrFQc9nXiyTAbctWBfrLhT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316172;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=H0n+7iyCWEQOTfDRcmx41VnKslWkrnka++AFYnxWKhg=;
	b=0sOQ3FUBkSJfRJHcCYn5E7ydPEGg/sC4Xgh7fWXqFH8LQ9gROtxEiCYEM/FMvR4J+xBO
	 BrQfYxhYAOq7iXssVzXI+KPKXmGkgTo73MxLOnuA+Cuq1uhYFtsWeoW6gGeCplVuhEhwg
	 8Cy8TI0Ri20sXyIitZTiha3fgzI32cbR+ojGtgKaZdMJnyhEEl3RvV4L3PpDjiRFuMG9c
	 b6ReAMnTXQOkM6zTWrMhuR78pfzwCG2WY2DuLERgxvJaxwaOkmCZ2StZkcVNs8vQPbCvW
	 7/TqmM9OC8b3Vevk38jOsWPpUPOUTh3g3pvQZd3cJdvXPSlRMCJFIzc6+wLxrae1sww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/KM034c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991CB606A330
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/KM034c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286B71F00893;
	Thu,  3 Dec 2026 16:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316172;
	bh=H0n+7iyCWEQOTfDRcmx41VnKslWkrnka++AFYnxWKhg=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=j/KM034ctgV2BZ6pqPgt3HSsuLsUwiAurI4HPh6t14THmA/oGfdGIIYTrCCP5twUV
	 f7f9XPW8Ct04oWsjG3sVLIUDFUVvm72tgkMOPBWj8izeewedRj4bVQAzC9d2n4I1qu
	 WlLzUFzGpUNQp3G53Ve96WAlNacHChOheWJCR4YNPFsVRkSJLt8GJMyJ2ct0/qeAVe
	 xww//UBmPOIua+NEDCaBgJ4cFh0I/pf5aKN0V5hFYyymu7Km5biSr02wZa/vWfmM4H
	 9vROmPy1+iDIrcFQgmxnxm5PWZFrN6NG0a8cgaFn9Vh8UIYhP4WIIUh7Ke0/P43U3Y
	 GU9j4F3BjjFcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CF6C3805D97;
	Thu,  3 Dec 2026 16:42:52 +0000 (UTC)
From: daffyduck via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:46 +0000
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
Content-Transfer-Encoding: 7bit
To: linux-nfs@vger.kernel.org, anna@kernel.org, cel@kernel.org, 
 jlayton@kernel.org, trondmy@kernel.org
Message-ID: <20261203-b221631c3-81e15a257566@bugzilla.kernel.org>
In-Reply-To: <20261203-b221631c0-5636da63b9c8@bugzilla.kernel.org>
References: <20261203-b221631c0-5636da63b9c8@bugzilla.kernel.org>
Subject: Re: kernel compile error in: fs/nfsd/nfs4state.c
 (linux-5.15.209.tar.xz)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

daffyduck writes via Kernel.org Bugzilla:

Confirming that, with the patch as described, kernel 5.15.209 compiles without errors, boots and works.

But, note again that I didn't test any functionality of NFS.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221631#c3
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

