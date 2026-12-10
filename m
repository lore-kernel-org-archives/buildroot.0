Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930B3606A68A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Isi7NVGu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P+2BDZx/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E88540CAD;
	Thu, 10 Dec 2026 18:11:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2u2dEIydIeLX; Thu, 10 Dec 2026 18:11:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28B2940CB0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926310;
	b=L20MAz2Zz5Ms1D8cnZ+60lxVsE/JmYs+hGSwil/UcpyBzjnZ52Bvn0DOsGCXURakxhcv
	 XHhgKAZtXqhqBp32vwLrFqZZ70a45n+/JoivKWdNjViPvi3CM+sYB1R7PYcwbFcUzF2kQ
	 WJL2FMxSWJb2QORCHGifa7ytaWCLOqhuDjTZ37MlqPhQo49NdASb05POi3HZbxXkstmtY
	 QqBJSulv1qeGRATsPIcsZJwQH5kTomIWaGEdsDggoLEFWUOytvllPxRifeuF61NQdlMHq
	 mnf+JMmX9/sqdnTI4styNmdktnbDy7/WvgAy4SgWwzl7V7SVaScogw6RYhfWLvWn/sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XznhkNozV767RcGy/Tfi5jfzXkjRZzwzFKOqQzdyezM=;
	b=Rt1VL8Q5GcB0KmVc5rgmwwDdcq9TBkzjZmO68iJG89fF8lupguSpZZkf0iVFzLgkXqPF
	 oSmiXgnERncBMEk00ByIa3H+47gU4Ou8/tL5CYsDvouUXjttpA43k69J3FT62AJYtDWFk
	 66u2929fsp9HmX+iOwhW8bCDpA302aZYdKyTuwYU5wKJmgOu2kL3n0APBNdgwaAwZOXCq
	 vmFTt4U0e2fse/S67ELwY8JgnwZXvmV5XW3YXf+o/x/73kgRVVRPHfXjWAIY5Ek0GaLWZ
	 VQJ6VTwH+fWYxjcZ/zK/iPtobHV4e59P2SRCt/MrH8I+BZd8D58ctP4kH9wp8aIAD8w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796926310;
	bh=XznhkNozV767RcGy/Tfi5jfzXkjRZzwzFKOqQzdyezM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Isi7NVGuhRajMT5rAKNQAGOF0DdZfjLJ2Fj5EqCIocwEjV/G15DaSxEPD37xrzKNV
	 Pm9mcorKnTiJevFPEfTFgH9LxNNIRoc1JOkq7TyDCtKxXmOI+s8MOIEyXykJGOz/Eq
	 edM99pFQHSCazFNbBxaAbpQ/UmAD8TmqUQc5MLkzHP0XWCXHpWFeDzJmr3JWxazExv
	 tRmypSLnjfSR9oGZ/1UoKeXYYLnPkNII3vZM74K+vL2YpJojYLlnk8nSzKq5MATtaD
	 XGVRtgtZS8r6iB2/J8TV2AVoT8qMLKxv9880kTLKSAmyLHhonrES6sPlvaJAgeA9XH
	 TcghkReVpRTDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28B2940CB0;
	Thu, 10 Dec 2026 18:11:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 240C0426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:11:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 15CA2820B3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:11:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yQT6Hhcf0xTj for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 649AA820A8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=P+2BDZx/
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 649AA820A8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:11:45 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bicIxCSprFYYXbicIx5VTF; Thu, 10 Dec 2026 19:11:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796926302; bh=8fzf3H0E9RGSRlqSpJ67Gl605zXy74LQcJd5BfIDak0=;
 h=From:To:Subject:Date:MIME-Version;
 b=P+2BDZx/Zq9WZIegMOc7vWhG9Q7PfmnLjM4a5P/8/DHdH/NAK1/S5nbRRZiNkokZ8
 Y3T0SaWhbWoW3Q8zUyz27sJD/sqEAUCs3LEJ+RQVCk/uiU+B5fXx9LBQHa338a4kMo
 fMjkTBTikNDO56UV5AA3v5O9hQQvg0JsJqs4kfVFOfHZQguhuHR3QVAVWvNzoMgGAO
 7cojdH9JSSAsGZHOFG4TKR1V1Fq7E1uY6Gx8OHKTQq37AWx3Sp34LUt/ppQVurQWem
 DwyruKD3B9gZ2O2u3/vhz09spv9YjGfpZk5PIvtNxrkhKpQ4lFjhZUL3RvzErkhOby
 WrwVsr4Lbx2Qg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 19:11:42 +0100
Message-ID: <20261210181142.2394129-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aNDd1PYIeu8rK5Yl@waldemar-brodkorb.de>
References: <aNDd1PYIeu8rK5Yl@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFVpco/uatl34tY0GREYfYouLSP3z2c3HlcLqhRUoBvluLmVTkPE/LdruM8/7mTlh7jvq17rTrWbHjWO4PP6Ds3LPHvtfQ2b5F1POF6x0Db7naSFoQBf
 4JFn/NQ0rphmnoCisq0KVgsRjW5u3i8R4+DqRMQ6lQkX1n41UTViCCcWSxFZ7bt8eyn81uXDZp1DWwrHQhiSjK9hJWi8ELgRf2q2QkRtemQh5CwnfkB3sx5K
 2p6LfLDb1cMmOh1U/jny/g==
Subject: Re: [Buildroot] [PATCH] package/x11r7/xserver_xorg-server: fix
 runtime problem when libgbm is in use
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

On 22/09/25, Waldemar Brodkorb wrote:
> -modesetting_drv_la_LIBADD = $(UDEV_LIBS) $(DRM_LIBS)
> +modesetting_drv_la_LIBADD = $(UDEV_LIBS) $(DRM_LIBS) $(GBM_LIBS)

The fix looks right to me. I checked xorg-server 21.1.24 (current
master): the autotools Makefile.am is unchanged, while upstream's own
meson build already has gbm_dep in the modesetting driver's
dependencies. So only the autotools build, which we use, misses it.

I've build-tested it on current master in the Buildroot CI docker
image: x86_64 glibc, modular Xorg, mesa3d (softpipe, EGL, GLX, GBM) and
libepoxy, so xserver is configured with --enable-glamor.

- master: modesetting_drv.so references 12 undefined gbm_* symbols,
  but its NEEDED list is only libm.so.6 and libc.so.6, and Xorg itself
  does not link libgbm either, hence the undefined symbol at runtime
- with your patch: autoreconf works, the build passes, and
  modesetting_drv.so gets NEEDED libgbm.so.1

> +Upstream: N/A (closed gitlab)

The xserver gitlab is not closed, and issue #1378 is still open. Please
submit it as a merge request against the 21.1 branch and point
Upstream: to it, or at least link the issue:

  Upstream: https://gitlab.freedesktop.org/xorg/xserver/-/issues/1378

Also please regenerate the patch with a plain "[PATCH]" subject:
"[PATCH 274/274]" comes from your local branch.

> +	select BR2_PACKAGE_XFONT_FONT_UTIL

This is already selected through BR2_PACKAGE_XFONT_FONT_ALIAS, which
xserver selects. It does no harm, but please add a comment saying it is
needed for autoreconf (XORG_FONT_MACROS_VERSION in configure.ac).
Same for the xfont_font-util dependency in the .mk.

Finally, the commit log should say which configuration triggers it:
glamor enabled together with libgbm, as on qemu_x86_64 with mesa3d.

With the Upstream: tag and commit log fixed:

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
