Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607CA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z/8Hg0JD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Vq/n5+YW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24B93606AE;
	Sat, 12 Dec 2026 15:32:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ImisV3PZ7Xy; Sat, 12 Dec 2026 15:32:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F949606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089538;
	b=WaK+LEtGbCVWeEvFN0k/2l3BIY5+yKlJIq29EaFc25bVAsm8GOUuc3ttYxX9G18f/t7M
	 90BFwnbARSxeSTmhT7M1hE/yGLfsUAlNHdcVo1RflzU6azGTX562F+kgqk2YY14NERMbQ
	 OgZmoLuJbpguQ4nvyMeuFjlnvClNfYS+XD3U9YrIkHEq+5i+QiyU/mL4wFCGrOnDiJD7o
	 0OJuwX6C9/gW4wmZUIoltZOwVULGtTTN/8qKMPA00vhPxfmFYWIFIlzLLXGvpsJnylEuk
	 NcGX0cfhcxMMAYC2a/eZIa0nBHpa7U6yt8rtRT87/jkJlfpN0V/zI0M29800h4kIGuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=QPRpwt8g0xxnj+Ix11yuoJ5wugWQyP31Ch6P3vCsl34=;
	b=VFRt4FLyoKSfY46Mp8qWrh577kEKBaamQ+vnaFa8Tf1v9I2CNLFs/X5hYDJ6WBp+L+0Y
	 hHYdS5ROZ+a6PTX2Q64mxdZ1lhn6wdUiYKC9mHaHBOGngcD9iHWl3jq9TCIoS+t3nZH1n
	 0iRtoSlZFK3GMzp7rdde3YZFZvXZXK8NN6L36+6ifTJ6sJlX5XrEs3N/qJdHwQdR5yORr
	 I1OrJmhRmxJLGJbpBl1p9e14aqq6ITgRUQq/AmtMc4WDh9AeVhWhZLVm3sbiuVnTAkQfa
	 yuO8Ri3DJTLm6+DyHkLywgfzCZ6dUf1JUCqjz07uKbEkfXmxX5bavio88oEo2hmD2Yg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089538;
	bh=QPRpwt8g0xxnj+Ix11yuoJ5wugWQyP31Ch6P3vCsl34=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z/8Hg0JDcIHoyBGcHL9EUJIyoxErrg8zEbZqDrK0B3BQfmWBnSeHRTuTa4ciZtdbt
	 Y/yv8OHiD5z9/Eobjq8214/m+CavoOtQcO3VZf1unzMZJwVfNceXAKt9ApMpUoZ4oL
	 iQ6L1aK/A1enflpdkPnu6bL9yatnZni1LGGiJqpNYnWQen5EILcTLu92k0ljAxAfHW
	 DZdBt+Qni5ainkdjwdjaIJ+2aMvwDLRbwjYg8NYuP2Qaj8+b5ZUZWx18mTBgZOMMyU
	 raco3M1i9T+ZY4aIdjj52f1T9fozcU1Mwlj/TWUZ/zCzJuoriVf3f9Qa7YtY50+dxT
	 I2KkBNtmhWSAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F949606A2;
	Sat, 12 Dec 2026 15:32:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 05E2B325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB98A810E4
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yk4ytT-H4Ub0 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B1253810DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Vq/n5+YW
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B1253810DC
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP52xcHUdiOfWcP52xn9QP; Sat, 12 Dec 2026 16:32:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089533; bh=Ic5wViSAT1n9BWR4Jm29/+mJI7fdEXR2PEF6WZ2p+sk=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=Vq/n5+YW6MZHBPu8JTBfSFzai2KK+E5T0iVUdEdfKPH7p0Bky/4QUZBTH62gEyTUh
 XbrVEINcOvGlfjEwNKoywAwYCypwwxllKMIHYRXB+2cUn3UGNgVEICHEW+vcyDyfzH
 MyGnyLIrT34WgGmLUgBtBl7LOr0G1FjB/DlIsunET39EmJ5bjfljsKZZJPtY2L9mne
 uGnnfaPNHPIScSOPeffxJET38HjzJ2UzRpF0uNYKHM8VkKxwxRJInOFWjZuzhfekBC
 xtxA9R+awH7LZ26kHnr8Y8e+qJtVpDsCbhgNKtdgO6+xX4XI+3N+RoL+5L+tZ8x3eH
 ieYEWmkhGu2iA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Guillaume GC. Chaye" <guillaume.chaye@zeetim.com>
Cc: buildroot@buildroot.org,
	fontaine.fabrice@gmail.com
Date: Sat, 12 Dec 2026 16:32:10 +0100
Message-ID: <20261212153212.1590811-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250113104252.889738-2-guillaume.chaye@zeetim.com>
References: <20250113104252.889738-2-guillaume.chaye@zeetim.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFE2MW+zT6N983EaT3uELIBXtGkT4RRPB6zPkRGkY2+MWGxjT/Jf3jXWRCYG/1oUXPWhlk7PHtyMyAesC2ubT3H5kV6lAZztkZ/ysR6dNmIOl4e7W5zt
 0RViFMve/CbufGwaViBgdJJc6YMnyqj1m79f8IFg7MP8mivjS3akkh737i7hqObxIv/IroirQjJsrrYdNG0FpoTs2tb88Mmoi/se0LQCW0KqGFkch17xizcJ
 TswEKt3aTiELkKC4nJSFwnOzatkIGLRHXSWx9byGHvl/GkaxmL2RMwIbL0H0C9yD+je4Tv0YrfkwdLFMK6JwdQ==
Subject: Re: [Buildroot] [PATCHv3 2/2] package/librsvg: Enable gdk-pixbuf,
 so gdk-pixbuf is able to open SVG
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On 13/01/25 11:42, Guillaume Chaye wrote:
> -LIBRSVG_CONF_OPTS = --disable-pixbuf-loader --disable-tools
> +LIBRSVG_CONF_OPTS = --enable-pixbuf-loader --disable-tools

On current master this breaks the librsvg build (tested with
utils/test-pkg on bootlin-aarch64-glibc):

  librsvg: installs files in <STAGING_DIR>/<BASE_DIR>

The loader directory comes from gdk-pixbuf's pkg-config variable
gdk_pixbuf_moduledir, which already includes the staging sysroot. The
install then prefixes it with DESTDIR again, so the loader ends up in:

  <STAGING_DIR>/<STAGING_DIR>/usr/lib/gdk-pixbuf-2.0/2.10.0/loaders/

Passing the target paths explicitly at install time fixes it. I tested
this locally:

LIBRSVG_PIXBUF_DIRS = \
	gdk_pixbuf_binarydir=/usr/lib/gdk-pixbuf-2.0/2.10.0 \
	gdk_pixbuf_moduledir=/usr/lib/gdk-pixbuf-2.0/2.10.0/loaders \
	gdk_pixbuf_cache_file=/usr/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
LIBRSVG_INSTALL_STAGING_OPTS = DESTDIR=$(STAGING_DIR) $(LIBRSVG_PIXBUF_DIRS) install
LIBRSVG_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR) $(LIBRSVG_PIXBUF_DIRS) install

But as described on 1/2, the loader still doesn't reach loaders.cache,
so gdk-pixbuf won't use it.

The commit log is only the Signed-off-by. Please explain what was
broken and why the loader is needed. The loader is also now always
built. Would it make more sense as an option (e.g.
BR2_PACKAGE_LIBRSVG_PIXBUF_LOADER) so that users who only link against
librsvg don't get it?

Nit: the subject should be lowercase after the prefix, and it is the
pixbuf loader you are enabling, not gdk-pixbuf, e.g.
"package/librsvg: enable the gdk-pixbuf loader".

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
