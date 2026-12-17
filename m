Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517663;
	b=Enh2cKbupTyDbjUCzppkiigDAze7QxISF8RWRruZ44p5s+NG1s2wTn+yq8BIZ96lTTIp
	 6HW+0KJbiWIGSefHQyk+LqvIFDO0Ua+4IQjhITv+2wg/v6OX0UuP3QfXQetwp10ErGe3D
	 7nE0UAJ1x5WLKdmpT04ZzG1mIgLtqnx/8+DwjbgoH7MqOE26EroHPmjvQmFfq10ZOB3k6
	 B5tcOz/BR9T5P42saJOAfJFGdg3MAPzk2GcjLfZUqeVWV5gjtoZoxMDd+0gOaK2VUkqiA
	 Lp+UN1I61qA+ZXgL3xg7T5EjLaACQ65GF0VR5J18Ac87vyLMzhDc6q1tUupdr6g9m+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=4bShRnlsZUQA3r/eLEmGr401phKJsP0JAXVs2hGpTB8=;
	b=08Y/c9UxP5yTGApyXYjgUtjGmIbExLTdtssMExUUqKAf42nq5llzzCKAGG27kLTZ7QJx
	 eEbyNHdIyh21YZwKyDgI+IzF/RZ8DMUjgrr1DM3oycj5RTSXLFJ3nJFKx5ObyF8Sucp91
	 j1JMP2gegPymkNu07lDP4aO7rp8sd1ycPMgghsNFUz00v98XNdyvsEAF70GnPLvxOB/aG
	 btlXrAB4PwjbAlARmoih2Cji4kwEj9AVGB5bUjLa3LSarG+KMY7itdYG2aEmcnuNpVCzg
	 BmKC01dtANkzPu2fY9JmvAyNkrVZJS8hWgZZ7Sghyy++FO+jTcqLRfoy5sB2ymD33ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnKYbWOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8527606A31D;
	Thu, 17 Dec 2026 14:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnKYbWOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4881F00936;
	Thu, 17 Dec 2026 14:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517663;
	bh=4bShRnlsZUQA3r/eLEmGr401phKJsP0JAXVs2hGpTB8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PnKYbWOYzdz9Y8KxWVycyMoUZuT4RcGuWWywqc54N4DyLn8i48uWXAKhpWHNh+LdT
	 oV7Lrx4Qj9XsCKaLtjZNXYEAG6B1quS1s8Rovoa3Tb3XbVp0paA5HJF2ChHzdfBBTx
	 U1tKRf7x1+Z9RYhIyGKfZHDJvDzVhnxYoINZI0Fj0ft2KJzH6Y5dvzY1712DmZ2b0r
	 06TuFwJfH92MVujDZIdhAf54SnQwbhxhW+/oa1F/OdQC7cyIb2rS118gRHhy0pDKHQ
	 bPsTb4klLmNIEC97cZzOmmOBMJvZeOAO19OR0DJBn6Mog2QutdgjQtg6ySgD/QjY08
	 Gcv03Ww4vJJPQ==
Date: Thu, 17 Dec 2026 22:27:34 +0800
From: Zorro Lang <zlang@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org, Theodore Tso <tytso@mit.edu>, 
	Luis Chamberlain <mcgrof@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
Message-ID: <ayPoZ5Jvn0nySuEc@zlang-mailbox>
Mail-Followup-To: Amir Goldstein <amir73il@gmail.com>, 
	fstests@vger.kernel.org, linux-nfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-unionfs@vger.kernel.org, Theodore Tso <tytso@mit.edu>, 
	Luis Chamberlain <mcgrof@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org>
 <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
 <ayPKWRLsooCE3HGs@zlang-mailbox>
 <CAOQ4uxgpWSEmBS=VTg+psVLowv9oXuc-=A9mByGBnoSR1_G-Rg@mail.gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOQ4uxgpWSEmBS=VTg+psVLowv9oXuc-=A9mByGBnoSR1_G-Rg@mail.gmail.com>

On Thu, Dec 17, 2026 at 02:30:23PM +0100, Amir Goldstein wrote:
> On Thu, Dec 17, 2026 at 1:04 PM Zorro Lang <zlang@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 07:50:17PM +0100, Amir Goldstein wrote:
> > > On Sun, Dec 13, 2026 at 10:29 PM Zorro Lang <zlang@kernel.org> wrote:
> > > >
> > > > fstests currently supports managing an underlying base fs only for
> > > > overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> > > > FSTYP=overlay checks.  This patchset upgrades that overlayfs-only
> > > > mechanism into a generic upper/base fs architecture and uses it to
> > > > add managed nfs support ('check --fs nfs').
> > >
> > > Zorro,
> > >
> > > I like this very much.
> > > The generalization is so much nicer than all the scattered if overlay
> > > conditions.
> > >
> > > I won't really be able to review the patches one by one, but I skimmed
> > > over the diffs of each patch set and they look very nice.
> > >
> > > I also ran a quick overlay run and found no regressions compared
> > > to the baseline, so feel free to add Test-by and/or Acked-by for the
> > > overlayfs parts.
> >
> > Hi Amir,
> >
> > Thanks a lot! Generalizing the base fstype is something I've been wanting to
> > do for a while. Initially, I planned to fully abstract out the base fstype
> > layer with BASE_FSTYP, BASE_*_OPTIONS, and corresponding helpers, completely
> > symmetrical to FSTYP, *_OPTIONS, etc. However, during development, I realized
> > that approach was overly complex, had too wide of a blast radius, and would
> > break a lot of existing usage.
> >
> > So for now, I'm trying to preserve existing behavior as much as possible and
> > keep the changes manageable, and we can revisit further refactoring later.
> > Since overlay is the most affected by this change (followed by tmpfs), getting
> > your confirmation is a huge help.
> >
> > I'll wait a bit to see if there are any review points from the NFS side or
> > others, and if not, I'll look into merging this into mainline with your
> > "Acked-by".
> >
> 
> One thing to note about the blast radius.
> 
> This change also affects test runners which are built around fstest,
> such as Ted's fstests-bld.
> 
> I had to apply this minor patch below to fix it.
> 
> I imagine other test runners such as kdevops might need minor adjustments,
> but this is worth it.
> 
> FWIW, both fstests-bld and kdevops already have their own support
> for testing with local nfs server and AFAIK the nfsd maintainers are using
> kdevops for CI nowadays.

Thanks! As far as I remember, I haven't changed my previous workflow yet.
Still specifying localfs in the local.config file, e.g.

FSTYP=xfs
TEST_DEV=/dev/sdb
TEST_DIR=/mnt/test
SCRATCH_DEV=/dev/sdc
SCRATCH_MNT=/mnt/scratch
MKFS_OPTIONS="$localfs_mkfs_options"
MOUNT_OPTIONS="$localfs_mount_options"
...

They are then automatically substituted into the BASE_FSTYP transparent layer.


If NFS wants to use or develop "modern" mode test cases, it can leverage this
framework. However, NFS can involve more complex multi-server architectures
like pNFS. Since I haven't implemented a mode for cross-system server-side
operations yet (which I plan to look into later), I'd suggest keeping the
original legacy mode tests for NFS, while considering adding modern mode tests
for broader test coverage.

By the way, I have a quick question for you. While working on this patchset, I
noticed that overlay has legacy mode, but the related code has bit-rotted
and no longer works properly. I left that part untouched in this patchset
since I'm not sure whether we should remove it or fix it. Does overlay still
need testing for legacy mode?

Thanks,
Zorro



> 
> Thanks,
> Amir.
> 
> commit 0a2d0d6045949399aa39739df9893f126ed9370e
> Author: Amir Goldstein <amir73il@gmail.com>
> Date:   Wed Dec 16 19:03:47 2026 +0100
> 
>     test-appliance: export BASE_FSTYP for overlay
> 
>     fstests is generalizing the overlay base fs config into a generic
>     upper/base fs model and renames OVL_BASE_* to BASE_*, without
>     transitional aliases. Such fstests ignores OVL_BASE_FSTYP and only
>     finds the base fs type by probing TEST_DEV with blkid.
> 
>     Export BASE_FSTYP as well, so the base fs type stays explicit with
>     the new fstests. Keep exporting OVL_BASE_FSTYP for older fstests,
>     which never read a plain BASE_FSTYP.
> 
> diff --git a/test-appliance/files/root/fs/overlay/config
> b/test-appliance/files/root/fs/overlay/config
> index f252a70..422f78e 100644
> --- a/test-appliance/files/root/fs/overlay/config
> +++ b/test-appliance/files/root/fs/overlay/config
> @@ -100,6 +100,7 @@ function setup_mount_opts()
>      fi
>      export OVERLAY=true
>      export OVL_BASE_FSTYP=$BASE_FSTYPE
> +    export BASE_FSTYP=$BASE_FSTYPE
>  }
> 
>  function get_mkfs_opts()
> @@ -136,4 +137,5 @@ function reset_vars()
>      unset OVL_BASE_SCRATCH_MNT
>      unset OVL_BASE_TEST_DEV
>      unset OVL_BASE_TEST_DIR
> +    unset BASE_FSTYP
>  }
> 
