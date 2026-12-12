Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67099606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SxlVrlpZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qa8F486N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F0216070D;
	Sat, 12 Dec 2026 15:32:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LpkuGvHm2Pcx; Sat, 12 Dec 2026 15:32:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4703B60706
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089542;
	b=U4mfUXFeuQgkj4pYC5Di404hSoTnWRg3FI9SNQKQutkBKj3XXKB0i2KWF6zLLTz/zGjf
	 e1+TQ01Vmo1I0XhJbdMX7/A8nk5Nd9REesCzGwpNEIZGGe/6gqysZlzRLJDJmr/0M13w9
	 0uCAIM5SWRDpMH5FSk+IGQFmpClZsrcXsOaQNcMHc2pv5CqPKYLHtJWYGdlSFcloJU0vZ
	 TZEexs7ugtTW8+Gz7jGRv07heGpFHW6c8DPxZULMC5kdD6P7axsn8I4vu2lbrXpB4ojRr
	 Z1mayIxvk672CBrL+zc4gcFcFPzykAP+1pKYw/E8AMvWQsdKSpbvEP1Zo1bQK+NLn4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ueAg+8kwUiUDdS5Vc5eYFLG2H4tN1NKL4b38SZ4x+j0=;
	b=JGn6ZEu2y5e9bDZapfVFZvE3haysSh87CLM2ksQn6xtcX8pkkW6hlhyAO4nbrQa6RGnl
	 8F+bQ9s7cpRKuksFfOrpGE9b9FMcni8S2F1HcougDX2R+gm1xbEZi5gU1ZzSKJKqTyC2w
	 vvgRTAOlR+WsImJFa2fjSA5TD1AJKFyc8VY+/Pdn1woo5fq0aWEJJo2suwoFL30h/gtg8
	 FspuPck1kM0kBTZBOZu/jl73ye2mevIMqiKAOlHADwS2hE3MxtdFyiiKR89qg7X50V/fN
	 JhTPcks92oK/0nSsAgiJ8cSLSfVbI6lsVhAi57pijxl7Jt8Fj3wckSE/tPBCjR1IY/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qa8F486N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089542;
	bh=ueAg+8kwUiUDdS5Vc5eYFLG2H4tN1NKL4b38SZ4x+j0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SxlVrlpZI74W2AHJIbku7HENRKBkXLpLvkU+0zaOv+PKbGXll9wmnT8ASZy52hv8B
	 Y8qLPLoOr2IxzgI/dPKDSot0AhnaYtidUo/GBRrCdF3Xz4c1i9BrIJa7RRcWnjgC4d
	 zwrhSYsQMMw0B4WCthU8Gvaqh6fm5zFpmRHlSsFPPsrcclaLGPVbcw+7R31qnwFMw+
	 fFzx1GyF+lAJA7ayZ0sxFgRVFRt7vyNlG5yBlFcC2B41yTGdGd26Mg77nOrmo7WxeA
	 T/u87VbTlY/FgZsSo306gymqVyywrCIrwaF/R5nGFnzROwBWFcgABxHkHGLnWUMrGb
	 Pgbj1iw8cC3mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4703B60706;
	Sat, 12 Dec 2026 15:32:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34FCD325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 269C2606B3
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nSiQLkXbKaeU for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 298F3606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Qa8F486N
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 298F3606A2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:15 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP52xcHUdiOfWcP52xn9QJ; Sat, 12 Dec 2026 16:32:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089532; bh=/JGj8q1USRK2uGzf/LKH93K5YSLTNIDDrwFAM2tKcVw=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=Qa8F486NISLD2VVgG0YrSslLG6q/Xbt6bRbppif/8UWS1gVn3PkrkWq+wCAi21n7w
 AGnWDV5rfpdh8OtbNhxW5nTuVsVO27mCjpxNKh2DYkp9w+HZ0B7G74AhR+POPvokRJ
 cZsgls12K7/PPDHyb/nOVTpia9Q9XyO7+wfeHyxHztEGl4npzOe/gMxqC9zR3G6cqO
 uSIXY3t2xKac+rkFKzey1jRwYYffGQnRd4ygdAOsPEkIqiFPig9Gfajnqq2LZA8u8u
 TDxS6f2SnkJ9JHdDlR8Hs6qlhBVJop3z7p46/V6pqHVaCle3yN693FYoynZR6skLYo
 NVLzi7mxUCpQQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Guillaume GC. Chaye" <guillaume.chaye@zeetim.com>
Cc: buildroot@buildroot.org,
	fontaine.fabrice@gmail.com
Date: Sat, 12 Dec 2026 16:32:09 +0100
Message-ID: <20261212153212.1590811-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250113104252.889738-1-guillaume.chaye@zeetim.com>
References: <20250113104252.889738-1-guillaume.chaye@zeetim.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLqICPCfgYXDhyFBQoesg9lUxE+WJqlR87u7YXvEZCtDlby5RoddJ+vNCT65TYvKPYyMfACon1Ffhl5c11RMgaUQEcGCFpEUHThdEVGYD8aEhcW/B4ZM
 TkKx7vR9RL0KR6vkQwEUhfjqlE/cATxlVCBhAXBdPHWR/URy85J8GCbqAHY7iYGcyO57I2POm13dJWKWetWOfVdommVC9k2jTuCvoasNJ79Zy/vXKVAKwoLn
 5M0JyMJY2QiwB9DGaWHkjBAqilTZo2i2TMfo3/spT1SaSMeXjMPfHiA86Ez/73GAfONAshkvasoKkyHU+vHnDg==
Subject: Re: [Buildroot] [PATCHv3 1/2] package/gdk-pixbuf: fix loader cache
 update hook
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On 13/01/25 11:42, Guillaume Chaye wrote:
> Build loaders.cache before rootfs, so it can include loader from
> gdk-pixbuf and external loader (e.g.: librsvg) instead of just loader
> from gdk-pixbuf.
[...]
> -GDK_PIXBUF_POST_INSTALL_TARGET_HOOKS += GDK_PIXBUF_UPDATE_CACHE
> +GDK_PIXBUF_ROOTFS_PRE_CMD_HOOKS += GDK_PIXBUF_UPDATE_CACHE

I tested the series on current master (bootlin-aarch64-glibc,
BR2_PACKAGE_LIBRSVG=y, tar rootfs). Even once the librsvg install
problem I describe on 2/2 is worked around, and
libpixbufloader-svg.so is in /usr/lib/gdk-pixbuf-2.0/2.10.0/loaders/ on
the target, the loaders.cache in rootfs.tar only contains:

  "/usr/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-gif.so"

That is because GDK_PIXBUF_UPDATE_CACHE runs the host
gdk-pixbuf-query-loaders with:

	GDK_PIXBUF_MODULEDIR=$(HOST_DIR)/lib/gdk-pixbuf-2.0/2.10.0/loaders

so it only lists the loaders installed in $(HOST_DIR). There, only the
GIF loader exists. The target SVG loader is never queried, and the host
tool couldn't dlopen a cross-compiled loader anyway. Moving the hook
later doesn't change that.

A ROOTFS_PRE_CMD hook also runs only on the copy of the target directory
used to build each filesystem image. With this patch, $(TARGET_DIR)
itself no longer has a loaders.cache at all.

To make this work, I see two options:
 - make target librsvg depend on host-librsvg (built with its pixbuf
   loader), so the host query lists an SVG loader; or
 - generate loaders.cache on the target at first boot.

Either way, please explain in the commit log which configuration you
tested and how the SVG loader ends up in the cache.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
