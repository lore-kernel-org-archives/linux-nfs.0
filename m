Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465448;
	b=ZNn7kULeJTf7b85pHzcOc40NgjSOrQkJ24jDA5MCD+rDaa9P0Dwpd091bhd5utuc4LEG
	 kcaQz/b/UsObZN4NnQuJaAAnZG849jC/Gt77TtPxGS4Y56noCkT4s+ad0yXrE6pre9al4
	 X0TjaqfWiEfOVkWuDS1ihafg8POyKzSCF3D6BNIWhP+2WSrMN6ZQLgjBDxs5poLpPEV77
	 w+r8KMmSbr6vq4pde2PFG6UCQvO6veMTrSBdmolWAhlJbwy9i4ut5B2VjkRB4HeBDR3j7
	 551gC/aN60RQ5FlAgCpjXlwtSM3ODVUIqZGjVFZ+yGB0ppPbaNPBaI/rG0HgxINDbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465448;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=k+FvFEWEs+5b+dXWWFOC72CO6Rrj5aVF2RYQwZRq4VY=;
	b=46c6MiPcR8C2PadZquIF5IozlxCnRD8emOY3cTfECP004mLm9YYBTzF5IQQ4GiEX6v9w
	 snAfeV5MrUHltS4/vMfHwR52A99GFnk46i3oF45heG+Kvj3zfv0bxL4bXotN4O031ioub
	 FaRYiiN/ZwioxBRVnXwcB69HYVrvmNggzs8doPBTU/mbdyXu+WLYv/8LLJVGNIHe5TJGN
	 O8K6kcUNkg3GHxNzW7glxtHQ+V2yPSbsqt3khxLRzYGuNvpIlnFqI4Xg6q71sOvl3ouA+
	 JZ5HfSDfhIJiACRA21WlJDjNW/vAn/FLUbiui0aPqfCqxFkbrP+eYePv06tj09FAWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtM0bihH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2AD606A320;
	Wed, 16 Dec 2026 23:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtM0bihH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D521F01565;
	Wed, 16 Dec 2026 23:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465448;
	bh=k+FvFEWEs+5b+dXWWFOC72CO6Rrj5aVF2RYQwZRq4VY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=EtM0bihHQEIx22GFdYNoggR+W/uF6qlMwnqyrwliPX2dRmnc+JBCzbUajdA2gRtkA
	 K8nbRbUuSxKLECRoKUf/Z2r2tm0aGUYO6P8lTvop6sYBzED5zcIVWhK0o0uU2OHrns
	 hViwhF/kKvFnarjcfQf4cVOrAKqyjfEpz2SqHUtXPLdUDW94mVtYaPhOQwLtofE2Q7
	 19uWFCUaLZ+cM2U5Ty7wPS4Qw+ESejdedw/F0gFYVwqZjQ5DSuOPtzr2q59WYGiGto
	 2R77GIL1NUsaBBgyDWDBHyDzVnxkquoTCltfzyl29WY58y9NVs6ZbxFLLPPVOZ/Gpg
	 szuf8yVM7MxBA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id B65B5F40066;
	Wed, 16 Dec 2026 18:57:26 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 18:57:26 -0500
X-ME-Sender: <xms:ZiUja2goIlBed_jtsh1eKO-IUUIKwBvDcGN2H4sWiqAbLZU9mMzLqg>
    <xme:ZiUjax14RxprukEw0nVAGGiKw58Dry9hNPlZNVoaVHq367FHBTQ--9s7TWj9dxfxX
    NF06daslkr96PALKGo3oVeUzajCCcpzYeWWDmoSYbuRRVnryNwDmJrI>
X-ME-Proxy-Cause: dmFkZTE/JtPRHFmfabWQ1shWSEqv5Ohy7BSs8kwBUA9reV2LDyWILF3s0YxLiD+KzQe6Ud
    0XkPQrAPT6FIfU3mzz3XxxMo8vDDokO5tz5+CUjDIrUEYe2iqAo6DSlHrzsYOVMFTVDwL7
    lYWkL9OXV2JzMi/fPayq9iJ0WD34XFS4sDSNVy/HoKGiKtCgEVrk0rAZWurNiV6t72noXr
    PELlDdb/Ay6zH/MBiZ00E6rg5T48Pqs7LiZ/fkzJYIzhmoK2AGIX7pUjdKzt+bJtRnZg+F
    5/8D/WNa1VoroyZ/T38mGIgmU7nNk5W8pjHGW6awUb7+4mumadMTXJkudBL0Lfu86MSjhz
    YtGSXJ8mfsAZ7rVUOsRcZKRGraACNClGJOzNBrX+Ysedj/K9Ccd7y9gFff6fg+Wq+aQzEE
    So229DXGt5+RO/9/lNbNkLFPE+/2IC5MNaPZo2uO9FD3KLLckzwXFYDlLodXKWyLzcCZcn
    mRGVvr+icC4HOqcl94AAFRyLQkU6MIeiIRp3psXSKDv+CeaMlYJ0pm/Lde5+0ZGFkAthcR
    Ds5GpYPD6+5390PPT+8Veten6KzartC2LUUeB8vwWyaiHCeTIgOZbhJR4FewwKRjWHL+SB
    LyKRf8PueMR2aWPWY+5rmWbL/3dGqWeczZmMf+R5WfmC0oB4xiXaftwrSZYA
X-ME-Proxy: <xmx:ZiUja6CHj852C4YMLZ31EuOIY81no789-4-3AnnuUOWhaK3z3O5hmw>
    <xmx:ZiUjaxFmQiYwuuOE0e6riitx3PG_CeAIchR1ElxRtxCLWdwqXFAqJg>
    <xmx:ZiUjayD0SjvpZPgGnKXDZMIZ8pGkFbhcalBRDHTjF2MPe7y-WzpnGA>
    <xmx:ZiUja_myM5Q797rcP9RMmlsDZKbHFlY-1WROaiPepmuKq4lYrJpD6Q>
    <xmx:ZiUjawPCeNRjJ2hYuSKa4iLSADABr9L1fKQBlHKu69F_6VqrKPstQOfh>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 93357780070; Wed, 16 Dec 2026 18:57:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AVfE7ZKxE8AF
Date: Wed, 16 Dec 2026 18:57:06 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <688fa16d-3840-4ca8-bf8d-0246e972e5bc@slotpi15m67>
In-Reply-To: <20261216-delegts-wt-v1-7-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
 <20261216-delegts-wt-v1-7-8651807cda2b@kernel.org>
Subject: Re: [PATCH 7/7] selftests/nfsd: test timestamp delegations as a local process
 sees them
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Jeff Layton wrote:
> diff --git a/tools/testing/selftests/nfsd/nfsd_deleg_times.sh b/tools/testing/selftests/nfsd/nfsd_deleg_times.sh
> new file mode 100755
> index 000000000000..76deb8f4a841
> --- /dev/null
> +++ b/tools/testing/selftests/nfsd/nfsd_deleg_times.sh

> +# A file's mtime in nanoseconds, as stat(2) reports it
> +mtime_ns() {
> +	local t
> +
> +	t=$(stat -c %.9Y "$1") || return 1
> +	echo $(( ${t%.*} * 1000000000 + 10#${t#*.} ))
> +}

sashiko.dev reports that stat takes the decimal point in %.9Y from the
locale, and a comma there makes this arithmetic drop the seconds or fail
with "value too great for base". Could the script export LC_ALL=C near
the top?


> +	case "$DELEG" in
> +	*"access: wa"*) return 0 ;;
> +	esac
> +	exec 3>&-
> +	ktap_test_skip "$what: client didn't get a timestamp delegation"
> +	return 2

If NFSD stops granting timestamp delegations, both tests skip here,
ktap_finished() exits 0, and the kselftest runner reports a plain "ok".
Could the script exit with $KSFT_SKIP when both tests skip?


> +	if [ "$during" -ne "$before" ]; then
> +		ktap_test_fail "$what: mtime moved while the client held the delegation"
> +	elif [ "$after" -ne "$client" ]; then
> +		ktap_test_fail "$what: client's mtime not applied on return"
> +	else
> +		ktap_test_pass "$what: client's mtime applied on return"
> +	fi

If the NFS client stops updating mtime for a delegated write, $before,
$during, $client, and $after are all equal and this test still passes.
Could the test also fail unless $client is later than $before?


-- 
Chuck Lever
