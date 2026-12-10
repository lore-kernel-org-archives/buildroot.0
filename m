Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C034606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O6KeXpwY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E7B1660671;
	Thu, 10 Dec 2026 19:44:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WpYqr_ttBmU8; Thu, 10 Dec 2026 19:44:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E809360B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796931892;
	b=fYUBGfDklY7NxZ8JIzQCJRI5P7rTSCckOWwxtZi9Fjvb5SDWBykwYf5Cfh5VhDTBXuJp
	 kQLgPeFtWrofXmzsmFzPNVfBb5HdDOeS28AHT3Lv0FMWK3yBXQZRZbVwhxuQkVpyFVMfN
	 9xwG1M4D8OZG9IPNWHnevHLvU7MZGuhg5Vdxukh24VZo0ZUW5wiFfG4kJpQoJ45cYG8RD
	 WUiMTyNrbTd7lSsvQGzec+QO/9KTHk4gikcVRaoXp9PrBBlpQHV+Ro69XDydKCWnXs2Nb
	 J4ccTe8RN4g0CoSIim8/bwF1Azv//V+GzUvhcrD5TiJzRMdQf3fDZDCNq9X7bKxbgzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796931892;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=zHAlxNHTux7/1JPS0dCt/cpKvKG4ow/0lKpfQ4G8WCY=;
	b=pbhW4FcHMDw9GQujSv9T8i7dSP9awYHal9p6NEX77NtMrKwsXVyVyYXQs/VLdKuI9oq8
	 9rg/FC8eRwnQ6YjC2fsbMBPZ3w7XJGudVaPoyHLwTzcwXP+4osDCRQbw3TDVbwjQ3zoxD
	 eRj69tKS59UCqcLhbG54t/c6gDa5RR1INTBcAGhHA9vzq07dh/Qkhn6vERb3Z41aFkcok
	 cyNko7wsFTOblcC6Bym+K0ti9nH3QeHfJp1SWM66XnFa1TLOAMURB5WGMOykk5OYbqmya
	 kG5VJOZTuqcdKFjCAiJWkcSlWDkQLCyG3TxAG0QjPuav2VRmYEJ0xYyhkv2Xby8e7zA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796931892;
	bh=zHAlxNHTux7/1JPS0dCt/cpKvKG4ow/0lKpfQ4G8WCY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=O6KeXpwYl8tDFTlhA483/W0OXfi0ZT8clNLq/dqdwork1URlyScT5gpgfU4ArJzB+
	 ZlNg2PSlVFK3xurQOZuOmKz4uMxXDwk/YMrKlp5mSD8SZ2cZU7HTm1siEHmcDs4UiA
	 ei/pLDeOsxrhZuuUKWZ3TfA1uRbmyt7HX3Yy+cm5QEv5zIKVz4Wqa+2FlVYxTq2i1t
	 JJi3YMSsa1Ph/M7/CbNrh241tQje8JcEQ9Xet4raWzNhn1QTrWYqcqfBEM36sxJ7kq
	 L2SxKkCtkVIfK/tCMuzDcQ1M+nS/cX1BUdFH78s+fLBpUh212M4Q/7a665jFFuJRRs
	 lZJ0X5aRe6l0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E809360B20;
	Thu, 10 Dec 2026 19:44:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A11132FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:44:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8775C60B20
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:44:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8jbCp03x6cCG for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:44:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20CA160671
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 20CA160671
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:44:47 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 2B4CD6014E;
 Thu, 10 Dec 2026 20:44:44 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 10 Dec 2026 20:44:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:44:44 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210164348.2838840-1-giulio.benetti@benettiengineering.com>
References: <20261210164348.2838840-1-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <9ff7060e60a70b4d9c611430ae1b36d4@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/util-linux: security bump to 2.41.6
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 17:43, Giulio Benetti wrote:
> Security fixes:
> 
>  CVE-2026-76642 - mount(8) post-mount hooks execute after helper 
> failure.
>    When an external mount.<type> helper exits nonzero, post-mount hooks
>    (X-mount.idmap, X-mount.owner/group/mode) still execute as if the
>    mount had succeeded, allowing privileged operations on the
>    pre-existing target filesystem.
> 
>  CVE-2026-78410 - mount(8) TOCTOU race on source path.
>    In restricted (SUID, non-root) mode, the source path is
>    canonicalized with realpath() as euid=0, following symlinks through
>    user-writable directories. Additionally, open_tree() follows
>    symlinks in intermediate path components. A local attacker can
>    redirect a privileged mount or post-mount ownership change to an
>    arbitrary path.
> 
>  CVE-2026-78408 - nsenter(1), unshare(1) file descriptor leak.
>    File descriptors in nsenter and unshare were not created with
>    O_CLOEXEC, potentially leaking them across exec.
> 
>  wall(1), write(1) - hostname escape sequence injection.
>    Additional fix for CVE-2024-28085: the banner headers still
>    interpolated the system hostname without sanitization.
> 
> Full release notes: 
> https://www.kernel.org/pub/linux/utils/util-linux/v2.41/v2.41.6-ReleaseNotes
> 
> Drop local patch 
> 0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
> since it's part of this release, and with it the CVE-2026-27456 entry 
> in
> UTIL_LINUX_IGNORE_CVES.
> 
> The CVE-2026-78410 fix in 2.41.6 uses RESOLVE_NO_SYMLINKS in
> libmount/src/hook_idmap.c without including fileutils.h, that provides
> its fallback definition. glibc may define it through its own headers,
> but musl doesn't, so the build fails with:
> 
>   libmount/src/hook_idmap.c:335:33: error: 'RESOLVE_NO_SYMLINKS' 
> undeclared
> 
> Moreover the fallback value is wrong (0x02 is RESOLVE_NO_MAGICLINKS,
> not RESOLVE_NO_SYMLINKS that is 0x04), making the protection silently
> ineffective, and the same fix breaks the build when libmount is built
> without mountfd support (mnt_open_tree() undeclared).
> 
> So add 3 upstream patches from the stable/v2.41 branch to both
> util-linux and util-linux-libs, that also builds libmount, to fix all
> of them.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
