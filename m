Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449E6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KGubbIhx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WxM08RxY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2387D60BB1;
	Thu, 24 Dec 2026 00:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYpgNQmL5APA; Thu, 24 Dec 2026 00:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3CDBB60BC4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070659;
	b=rlQRa79FjMzoQbfLH+XlAQJEh79junIcJKAozlF7ge7J6UELmosGKq7/Va2wL2cXLsry
	 +SXzfVGpaLrZiy0aoTOahwCqHWCmC3U0NqmMUUa/CZyF7sHJZu3EIKgZupM7W5LHCxZYs
	 9cSih67QOv0PF5LxS2sAefulNjgmQ5atqSTHmMCjgxci2HdjNRC+f7Z5QKVioQ44hiDPB
	 f4E2yCNv0YxOsXTx81ymkbr7kzplyBi8+cpeJVy4XYYnRby1syncAAzJ+dpvegSV1cemF
	 i/SfL0YRKmMTSmhTUg50asgHfz4vBejWtr3SJxiNVaF13XwftV9xl15rIR8MDu6D+hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070659;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6GYjOrvOyp4QC8di3vkuBDx6GKFQXYCfTo5ck/o+Xwo=;
	b=rkj+MMmBmEFXOU7GEANmDBDzV3wsGs/l0nWeugwfuFGxTq7qHKjsOTCNnZRaiwVvXtjh
	 cP1ZksiiuyCP0KUdKLhBUCp8bgdRg6VbsuwLadgKOBKPm6PxTt+FRt8ggsLiY55tKbtIL
	 IoYehkEbC1BtTHmiPxPDGXiu9GUw/oTjkADA8wx4gYvl79a1dkiSO0/GSrppPBNKh8DEO
	 CrNE/JRoMyzv0K37yy0+tX7baT2eZVyi7b4rnHJ1HpAMVMonpl2+9b8y0Kypqw+zVe/dV
	 475d1NXz2GK6EtOSaLsOLMw2PnN3sD11L99IpwahrrkgUvA7hyJc8q+xZOVpHi7U6mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070659;
	bh=6GYjOrvOyp4QC8di3vkuBDx6GKFQXYCfTo5ck/o+Xwo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KGubbIhxE/h/WKS+Y4PK4UFycDA0RM05hDVBKlkarN2uI6rFnNb/3zYNbx+xZ8Cet
	 h2/Q92OBeXbPCxYgrjVkAvOGsdbcnPahcI+XD/fWz/KKdnCHvhuXuknqr7fTtJU5P3
	 ASM968T3K2XGRvf8sCVdQ38/UFcvYgXBP1Dvh39E6m1ckEEd5YxLW34cBXqThTy2TB
	 vWRS711wMAA6rIqw2BZl2i9SxW2UPD8HxIIDs0oRZ+M5R625GtXzHNBK1jqfDTaRNQ
	 NXYl0zZCdVknl9+khSHJqXhUjGgG3R42EbJTch230u5WQWEIQTQRGGWieeTfChDsmS
	 PyvKvH0576Sbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CDBB60BC4;
	Thu, 24 Dec 2026 00:04:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BC391A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 51DCF40B87
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8rci1kYqa2Xq for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:04:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 24ED540B77
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WxM08RxY
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 24ED540B77
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJXxqAvNkTaPgWJYxQv1k; Thu, 24 Dec 2026 01:04:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070652; bh=pvIxnDCsg0+9mI83Se/BkYOkWSYzd5AyFKbQ7NgL0j8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WxM08RxY4OfR6hHW3YyOylzYArxTypHsUQJP3BQiTkL/NBP+UFq/9ZzcfdroY1+79
 475yzMjqrObCH062PajlUyzrvnJBFhy4p1TlWITrMU+0sxsj/RyEZp9INgXKUUzq8y
 yUTVB0/RnH7qYJ19D9IeZL+TcGGGxOlt+i6AOjCuiePMc+TqnT/z0rsjCWyoBBeQwe
 ifTALgFR6qim0MMlZMAEZjZ57tEDlE51tBWzWNwd8Zt4lNSn0ARZrMg2dPC0ONaDnb
 nQ+HrQTx2UFluMOmGfQd/g7EEN8liege85yYWRC/6iZrD+V8oaowoMsLoXepkAzYDA
 +zfz+gSOblFEg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251223221527.62560-1-thomas@devoogdt.com>
References: <20251223221527.62560-1-thomas@devoogdt.com>
Message-ID: <179807065204.901642.3022495597176215041@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:04:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMY7xMD3dkxIliZJ9pNFlVVetcxkqbpEPTHKFLErNXxcljENtN3JkNSZHBKayUvBD5cftkSNUAfuekMt4mxyfL2e1FJ/CbundYKDf9O6zHMhrvXFhrs0
 /usbPbmbFqNhwVThCIHOiKN6GA6MH10JrcG1IRNHub4gYdjykVIFPQhMCvkPnOd9cu/W34XMHOtwkDpoYUp9pEbtyrjvkm+/kV0UdDbgVIKJ2FxmxU5vNmfH
 tr2yva9p2L7f2KEpAbQS78lw7p5U6EM1mmaNbBi+XbI=
Subject: Re: [Buildroot] [PATCH] package/sbsigntools: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas and Hendrik,

> +SBSIGNTOOLS_VERSION = v0.9.5

The target build failed with Bootlin x86-64 glibc and GCC 16.2.0. In
src/image.c:515, image_hash_sha256() sets n without using it. The
-Werror in src/Makefile.am makes this fatal for both sbsign and
sbverify. I removed n, its initialization and its increment locally.
Both tools then built and installed. Please include a fix and submit it
upstream.

> +config BR2_PACKAGE_HOST_SBSIGNTOOLS
> +	bool "host sbsigntools"
> +	select BR2_PACKAGE_HOST_BINUTILS
> +	select BR2_PACKAGE_HOST_GNU_EFI
> +	select BR2_PACKAGE_HOST_GNU_EFI
> +	select BR2_PACKAGE_HOST_LIBOPENSSL_ENGINES
> +	select BR2_PACKAGE_HOST_OPENSSL
> +	select BR2_PACKAGE_HOST_OPENSSL_FORCE_LIBOPENSSL
> +	select BR2_PACKAGE_HOST_UTIL_LINUX
> +	select BR2_PACKAGE_HOST_UTIL_LINUX_LIBUUID

HOST_GNU_EFI is selected twice. I checked the Kconfig definitions on
master with the host GNU EFI patch applied. Of these selections only
BR2_PACKAGE_HOST_UTIL_LINUX is defined. Please rely on the host build
dependencies for the others.

> +	CRTPATH="$(STAGING_DIR)/lib/crt0-efi-$(GNU_EFI_PLATFORM).o"

CRTPATH is a directory. In v0.9.5 tests/Makefile.am appends
/crt0-efi-$(EFI_ARCH).o to it. Both assignments here already include the
object filename. This can go unnoticed with tests disabled. Please pass
the directory containing the object and avoid the configure.ac search
overwriting it with a directory on the build machine.

> +SBSIGNTOOLS_PRE_CONFIGURE_HOOKS += SBSIGNTOOLS_RUN_AUTOGEN
> +HOST_SBSIGNTOOLS_PRE_CONFIGURE_HOOKS += SBSIGNTOOLS_RUN_AUTOGEN

The host build succeeded and both sbsign and sbverify reported 0.9.5.
However, the log contains fatal Git errors from trying to use repository
history in an extracted archive. Could you limit the hook to preparing
the CCAN tree and let Buildroot handle autoreconf?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
