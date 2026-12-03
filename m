Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316185;
	b=PES9J0RzqyXz847APSCooFD0En2Vsf296yesiOBdC8vBuL78jVdJ+AxAC5IL7s77myTm
	 ugdfoKQAEMrfTb/G/RA7L/k14sbSwMqz9bXB5X0et6N1AYdztMNzROl8mfW5MATO3H8Rb
	 yv+IgeZ79FEaKp9uABW+XYveF8lQbz86lXwg26bGuSYy00h7wRWTfhFfUScLU8iCGELAo
	 SFkwxk64275AxDlv3IK/GWRz+DSJUx6YeJtbIvDk64M8SkAwlVlq5fGouQ2ZJSiUIgOyb
	 C/HPn7gcbVurDGKLzBjw+q1v4Tf3jMA2IT9t4xx2ekIBg+ZjSnZaZ+HWORF0HotEYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316185;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=XTdSI8LTXz+dg12YogEzZe4BgjH0cs8fkqXQNjQ1Ipo=;
	b=JhVR3PAUeoSF0nREkMEtgqu8yE+FEmVmqb3Kw74ZD6DHwA1aMMPaKLewPN8KZlwEG/E1
	 bvpB9AFEiTV8I1Y0jy1hrqXgOv6ToSQBllyu4OPNx9TEIUzt6rZ6g1GYA6P7MpuKxc/EM
	 zpFxtXkGvjAeJzfUch+5ff3Yg0w/1RmsUY4OchNzH2ws54eMPpEAs5WgBxhrk7/XRuhjS
	 zQd3NmjQasUBobSg3RzI+Bpz08WwTafQoBZPuYBDEUUv+pmFh86apaiUCS1WkyrOYqgKe
	 4wM5DaX05p2pcIeeWqS/w9ihM5DjY1aOXO1i0dIGVxejopOMy89oLYVPinFQWiJURfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3e5orSN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E8B606A33C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3e5orSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255001F0089B;
	Thu,  3 Dec 2026 16:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316185;
	bh=XTdSI8LTXz+dg12YogEzZe4BgjH0cs8fkqXQNjQ1Ipo=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=J3e5orSN/xrPJf6U5lb5+W7pso9EWufFjGpwqNwsa6bj5FgWeXRXOiq028XTcEXJ0
	 MCcGk1BJ1bWe4miQ0zM2KULA9PK0hQHT5L0CbbIU1BD+pF6Q0ae4jyHD3pPBMXbHVC
	 zPd1oTaQaVPzUp9VP49UbGwPXW/YZ9zGiXqnj0CfPHVKyb2iqrZaYXDzq0l9OMRgY9
	 IGh2PN9g2MUuj+HBap44CdnDP2SiXA/EmC97DWeJpxPmWv+JWN3aP7zBpA+XZVTbaB
	 tyZLUSM1RFgLK5C0E7zgFFgvuzZM2q45Aav2jff0appZ5ZFtq2rukIyBEwdW7ODfuJ
	 ziPwjhUOULkyQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9E63805D97;
	Thu,  3 Dec 2026 16:43:05 +0000 (UTC)
From: "The Linux kernel's regression tracker (Thorsten Leemhuis) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:43:00 +0000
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
Message-ID: <20261203-b221788c3-634d042df302@bugzilla.kernel.org>
In-Reply-To: <20261203-b221788c2-c2f8f16b02af@bugzilla.kernel.org>
References: <20261203-b221788c2-c2f8f16b02af@bugzilla.kernel.org>
Subject: Re: NFSDv3 alone can't export btrfs dirs: mount.nfs: mount(2):
 Stale file handle
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

The Linux kernel's regression tracker (Thorsten Leemhuis) writes via Kernel.org Bugzilla:

(In reply to Marius Dinu from comment #2)
> No, I did a git bisect down to v6.1 and the bug was still there. 

Thx, in that case it likely doesn't matter much and that path not worth pursuing further (and is nothing for my todo list).

View: https://bugzilla.kernel.org/show_bug.cgi?id=221788#c3
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

