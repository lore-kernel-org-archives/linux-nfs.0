Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967321;
	b=xFMjC6fi2WGwXYErKPCL10srjcHifAPBDQYizHn6z/RJH4EF9AVf1VhMltWduekx0n99
	 BpnXnLUerojBwB2kfQzUbCUF56JFz/LYmVq+3mW85fpg6+lEjFeBBExDB0nPfUEMsC8+p
	 rEZZoZ0g9k3YHMRqW8SXJnALzr1+qBmw75exoEAKq+pHnxD/aDvkWCV0P4vFA9Qd2vH7o
	 0kTqmMHO9jmgxowJH01fWtszWvYPIKE+oWHFMNge+pGdegQd4ACPyebx7k1wogMJcUCu+
	 t8EKuAp4j3eRwXqvkytJHgyDPY0uVZRCVR/qOzklXb1UllZEUVyq/tfB+xTU0HHdXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Em/tYtjLYr1kZd/p+bpvYj53/olyCfdEHN4HySCLdoI=;
	b=JhN4BGS+m20hHu0HvmN+cXtPLApbWf7DWiE37ytmcwybCtUlBbwY8kL3KeCSCGnspUi9
	 py0mmzK4tGUTBD5I5u8SqSiO+UQskBWnvhr4SD86Z+3eBYxZGSAP56rcFtiV4KsnLXga8
	 VMXn+JNCcJZTxoXDAq9VQ0q0AIEY0h3mmfprpkRUbIf56WwZeMqiTTBFTrUrMzQEUA20O
	 wfpdKJUF30PSUdawsCsbqnTmKwt/122ObazYxEQ7Y9kgxTz8K6dE4MVrf+9xMv1v6Lzil
	 8ubZ/XWxEtbh8trVVQRkLRIC/UgcY5meJS6X3QYZNlhdISnxTGd0rWOjxTEmZpmCSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPFwekDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6887606A333
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 19:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPFwekDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5FF1F000DB;
	Tue, 22 Dec 2026 19:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967320;
	bh=Em/tYtjLYr1kZd/p+bpvYj53/olyCfdEHN4HySCLdoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IPFwekDS2lwvPrn/krJNDXOZyxMFiuT3R9YE5+chWztJo9DF6dIU6ogSaxYST4C3X
	 t+DAMi3Zxc3lxdRZvWIThIQcEGbIT0Ak6aRH3cKd/5rwPRJYOoQyIlLbcOEwZk8y/O
	 0LA9aX6Es5QozFiGIrT0mKnJ6wQ4jNIcclS/u7dMZmeYmjI8C/I+ckma+uMwEIgZhG
	 BVPQyOSBUgq4L/sX4PYkdf29BJkzddWiT7H251qFeoVMla90qo0wq0vspyxtA7LPoc
	 Bmue2qjwAD1SDfJrc2HI1HPg3NZeNhBeM5LgCeQlp95qtgjhM/s8E/8jKE3Wnfx8vu
	 KUtMojMyx0qxQ==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfsd: replace smp_mb__after_atomic() with smp_rmb() in nfsd4_check_conflicting_opens()
Date: Tue, 22 Dec 2026 14:21:57 -0500
Message-ID: <179796728221.696345.13586297961111181835.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179782992657.3852368.8033146309864761630@otcaix.iscas.ac.cn>
References: <179782992657.3852368.8033146309864761630@otcaix.iscas.ac.cn>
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

On Mon, 21 Dec 2026 05:12:06 -0000, wangyang wrote:
> Replace `smp_mb__after_atomic()` with `smp_rmb()` in `nfsd4_check_conflicting_opens()` (`fs/nfsd/nfs4state.c`) because `atomic_read(&ino->i_writecount)` is not an atomic RMW.
> 
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `fs/nfsd/nfs4state.c:6621`
> 
> ```c
> 		return -EAGAIN;
> 	/*
> 	 * If there's a close in progress, make sure that we see it
> 	 * clear any fi_fds[] entries before we see it decrement
> 	 * i_writecount:
> 	 */
> 	smp_mb__after_atomic();
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: replace smp_mb__after_atomic() with smp_rmb() in nfsd4_check_conflicting_opens()
      commit: 3b745e94f7ef7e55bc5da1767d936251f1495eae

--
Chuck Lever <cel@kernel.org>
