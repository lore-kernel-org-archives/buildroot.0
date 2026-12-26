Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5630606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TIHLoV+O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bMxAAR7/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89276405E3;
	Sat, 26 Dec 2026 15:45:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IBhNePtjZTaX; Sat, 26 Dec 2026 15:45:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C2A5C40606
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299915;
	b=kNOOwRSgYFWZyDwnPfszivIOiq/0LvTALbi4uMBZU5VyyhAH8bB0jNJ11A8H37EbAmss
	 /ak3l9mGWLsdUp94gFDoyfqz+WMgHKzTKz9htmOMoGCV4LuYNZxydhsf+jbKJZcoWjsoD
	 wJDtkxSKG28dG2i/CJpDL84D/UX1GXzwaAVZrzuI781VpHTwe2R5ntm8VLs/v6E53wirK
	 DUB3MkJNnU0nMvzMtDWTuzA1lzsjQMJHCgEqEgiy4Mmyaz4FKz7mLpsOi8eegOny4ysP2
	 5llcD0eCiuRixv35sxw/D/DDnQHMzkNLmWx2FIe0MJ5Ml8buRuAamYTmnQfuPQi1GVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299915;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ANtRulZWzY1yavD+pnozTY2YdJX0/MK+8L0PFEuzW1c=;
	b=gTGRNu9XflceLNbFd5QD6YkwXLtpvx9r0UDUenzco3C2ZZnKyMCzrn3E5zanGCgm9764
	 sgjJAZP5+nyZ6O6duNbkS4qs8KAxxo6c+p7BIFDWkKr2QYRlQ33RopKD+oryjiFDOBBtK
	 MG1f+Di973E0R80qrTIxIum2s2N8E3bweVJNY/5Xkj8xpxKTHIOt+sUQxOSRCBtnAihYJ
	 vEMd9KFfS+vPpCnupdkZKa7Wd2iWMAXne9aBeXJy5kiu/3dUXihjXRRE9F0EjNjmGiY9q
	 kx7yi7VnHVtw24BrkwHiFQYrz8DzTgdRhtJ4TehksSD1CUPhf6H7NaH6EuXdi512PeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="bMxAAR7/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299915;
	bh=ANtRulZWzY1yavD+pnozTY2YdJX0/MK+8L0PFEuzW1c=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TIHLoV+ODWcCjJli6t+X871CSx5CazUlx4EGoN9ztJw4NuHu+6/jNQNiZA4uaboaI
	 tDoqNqUu+eR7/wHaOTOgKmuvEy7ftyRwPqavWj/I116VVPkLek4lsJqQyCwdg6erjf
	 tmeAhWCabEUhLoYlrULPFs3VnpESQtUzZY/DFI7xXCAGHIlJJ3A65LaJNsFm067xC6
	 51aZP3/znW+FeVN2E2BwSUyrz+s7t8Illge69+3Uxn5E7OTIuUBZBt1dQVViilcS+g
	 5Z8tvxXbE/T2B7+0WHCgTknGG6jN8+tMQo9/J8o5u7yQkpBeIVOHVsoEkpyzCb2Bkv
	 LeF/3VD1aBwdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2A5C40606;
	Sat, 26 Dec 2026 15:45:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6014B22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5210D4062A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NESDQIkh_jEc for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 70D8240543
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bMxAAR7/
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 70D8240543
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxCx8CkUct6mhTxFxIZqJ; Sat, 26 Dec 2026 16:45:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299909; bh=WpKJp3z17yLalDycrr3J405lN5CcnGfDiS95Wl7zs44=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bMxAAR7/IELiu2OSMm3xFuklCWZzb3fojYOs68uujt8SI2FhafPh+Smm/N6nbD9F8
 csWaYyNslP0un1iAtm4SCz4S2zcZsChNRX07yW6POIhAXe8MTWUvoec/JqaWh2O1tx
 DTBBTEx2gPp1fhfqjaVuuV1yM6qxHOVnnehEffMSmvJpDoE0nqTzgn6/p+4qg4CyWt
 JiEu9usL1m/DGcSX//Cq4gBzVFzb5kkbeVMuzhFg5ymKbuC5iksKX+5E2E71V/Jyqc
 rUX7VelYoVFC3/jdywn74Fo5p1aN1wSn39gxKKK0QRHAa0UTVwCA03G+KkaVxr7Roh
 lDeEeaBoeVWdg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: tomas.mudrunka@gmail.com
Cc: buildroot@buildroot.org, aperez@igalia.com, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113145201.2357363-5-tomas.mudrunka@gmail.com>
References: <20260324130037.1411867-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-5-tomas.mudrunka@gmail.com>
Date: Sat, 26 Dec 2026 16:45:09 +0100
Message-ID: <179829990907.3125045.15056229362504722763@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKwGxV2YqGz2Gr4rPB0djAn4orfrYubRSkr2ObwUUAvSqNES0xqfRVXoZOS0zoWP7YNB7gC8oxbwWyrIhas+9+BEr0jVpCgQYl2keLnS7oXk1KJ5AOkC
 XzwT4K4OJ86ANwsrMR7RsJayJ20RAdDoLOqj67x881tsLYxFSSHzAPCIXnpbOET+/SDilHNUbQUyGNLuuuk/k+kNLfQblpc9DJ+mh4t8Nvq3ja3s1XpeGTmQ
 ieTGqEaPhXcCZsk66hPenJMX7SVZVFx6kmCPJB+7M3U2/OgHpcsp8GPuC13q+qFnMq/Isziamnqk2eVsDJmaXzbsGJZkwRew0hza83x3JDi+0foVT+PHVA8m
 mUfXCsHb
Subject: Re: [Buildroot] [PATCH v2 4/5] package/hidapi: make the hidraw
 backend optional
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomas,

> +HIDAPI_DEPENDENCIES = libusb

I built the libusb-only configuration without udev and ran a program
linked against libhidapi-libusb. hid_init() and hid_exit() succeeded and
hid_version_str() returned 0.15.0. Selecting libmanette with eudev
brought hidraw back in Kconfig. With eudev I also ran the same probe
against both backends.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
