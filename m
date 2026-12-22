Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB5B606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BmGDp/DP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gHSx3xxY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0A9460A9B;
	Tue, 22 Dec 2026 22:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtbg4B2jlcqA; Tue, 22 Dec 2026 22:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D860160AB3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980005;
	b=WkRVmf9L/a9bKj8CMrZZKSi2Yn6kejKj0vFxvSR5xkDnqKS3hQLrBJMGYhDYjXoG9Ntn
	 YAi7WiTEv+uBWB/bjPA0ropMKrvWPbP3UA6BjzpSerd7pfsmzETzxg6FR0CYVNkZaMWRk
	 NLkLYFtYGZ7HqmMkCfzCVPI4DiS+1dzCNuBYvRhV7UmG/Me8XHEgiMOnxBuUw0Byh6fsG
	 IJVTCqjcDqYFtdT+jRCEFIbcsscn2oOJsrW3UbR/dcC3i6eCSU5GM2q3HiHHKyrutH/XR
	 7PHjN4pf1V+z+9WaLKmKGqIpY79AJkIaFUn3OnEI3OZI4gojTFEknBEMMPcjKrDaNLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980005;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pOSJKCFJZoPZF93RMAmVx4Bq5OacM6oyT98efgaJPQE=;
	b=sMw008lKlMFu8uAmYEjSviRIDj8HGMdcQcFGavWGEuXtBJV2JTI6HeuowcwPURt7IgGl
	 DFs0dH6NiSBztWl/C9uOczVfp7iL9racPXrQuH+kTMA466xkXUt2mZi5srBxM7OIa7j5L
	 nZTgOq2YrFL9L8jJG7tikBwrEchk1nei5meASlUgjI2f1k2XiiNtgjzP4oKb9Y+A9PJ66
	 VzepdvSfVIcpj7TphRhFSVOAmCUNiYwRF0qEh6rTUEwvrUb0lFxygjc8hJdyfO7l03Lve
	 vwbWPEDuJOMoSwodivsTZMLGDIZqWC0ZBu2A27sukCXBegvIWH9cGmCSgJNB58GgD3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gHSx3xxY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980005;
	bh=pOSJKCFJZoPZF93RMAmVx4Bq5OacM6oyT98efgaJPQE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BmGDp/DP1EAq0hyMm13kFkMrTLR2rB3tkkq0U0oyommWlINkXvErE0/tsbg/zp9g6
	 dlHgcoKxvsTDA1cUj3gfWnbENQV1i1zbNFoS93LuQywOic7SazSSJVSaKFO2VML2gm
	 ypjg1KEb0gBRzj6HbtJLEswb4mhErpgOmWUtOLU4ZGuqJs6SrpmVA2IUCB2Js1WbtI
	 eunnoYTmnGpzC09YZPx2gBA3tpRlS8D8ZjntMrrQWvb7DgY1OS0hmIEvHTSJN35a62
	 AvUASNp+pnqOpJMr2e+PQrRTa1gbelsB+hNl7G3/ePBRgLzwj8G8RJ8apBPPjOXYc4
	 dniYnK0lyJnoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D860160AB3;
	Tue, 22 Dec 2026 22:53:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9ADD030A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F13B60A9F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U4FBionm4whG for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4119460A46
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gHSx3xxY
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4119460A46
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:21 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jPxSCobW4Wdg8jPxf50D; Tue, 22 Dec 2026 23:53:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797979999; bh=gDpKtWVwHkhWyxxaF8ZR7QCuzZCpHSgKFwRSwlyEof8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gHSx3xxYTlgP4JpGunxZiY8bEWdgR1tHP/gqRAUL7oi8ufZX7bCxuGEjdCQcK1zDl
 wymYNQUcra9G4dTRrzsPi4EzPYpPrujZoJztrzQvPC4Osm835XSgT5UHtEqlHY39jE
 2aAXF5OB5j6gPM7fZzWHB7DhR5aJoWfYNpaB6mJWxeMe45ug5LAIxI0hEp0csOZAlZ
 gpy4ghNpKA3llBHNbnx1LUDKZZ4B6ApxQFfyjj4cHnvm7RuTyvmMb4+EaQphlaxUP1
 Is4pZfAOTeB75/KaxpQ45D7VQiFBmyUe7AVuD6wEO4ymI/jo8JXSH6uJxMnmeaNKY+
 wxL+644zlMbqg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Norbert Lange <nolange79@gmail.com>
Cc: buildroot@buildroot.org,
	Sen Hastings <sen@hastings.org>
Date: Tue, 22 Dec 2026 23:53:19 +0100
Message-ID: <20261222225319.1490247-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260121144345.1587764-1-nolange79@gmail.com>
References: <20260121144345.1587764-1-nolange79@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJXaS7TXahYdKNcheT+0gMikxlOUO473WShZmItQdNhkoBGlQPyU9UhVylz/qPEQYvb7ZbODDQBufs4EGEvTTpk4lF4x8RTsVh9Bt2zgsmfZ+U5X3h2y
 mXXf5R4sc3BWcDI5u48AYNqfwPOKEZQIeGD5xKLd5APS8CERFTEszVlbmNDmk3HBfWLoMOIDwo2nH3ThcwEgbntXkz7UoIoJzN+cYLRqr/sgNyVymImm544T
 LrnTKtAgMyT0+0J/OTZ3WALD5RHUP9+Z3IFfgBeUUDtybjtcgXxI3BV2MFrRccNL
Subject: Re: [Buildroot] [PATCH] package/systemd: also run preset-all for
 the user units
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

Hi Norbert,

On 21/01/2026, Norbert Lange wrote:
> This will enable critical stuff like dbus.socket.

I've checked what the extra command does on current master
(033496e3b6), bootlin-x86-64-glibc, BR2_INIT_SYSTEMD=y,
BR2_PACKAGE_DBUS=y (systemd 262.2): I took the target directory and
ran the host systemctl on two copies of it, "preset-all" alone (what
master does) and "preset-all" + "preset-all --global" (with your
patch). The only difference is in /etc/systemd/user:

  basic.target.wants/systemd-tmpfiles-setup.service
  timers.target.wants/systemd-tmpfiles-clean.timer
  sockets.target.wants/systemd-storage-fs.socket

The first two come from systemd's own 90-systemd.preset for user
units, so enabling them looks right to me: that is what distributions
do with "systemctl --global preset-all" too.

But dbus.socket is not among them: with the dbus package it is
already enabled, since dbus installs
/usr/lib/systemd/user/sockets.target.wants/dbus.socket itself, and
the same goes for systemd-storage-fs.socket, which is now enabled
twice (harmless). And dbus-broker doesn't install a user dbus.socket
at all, which is what your other patch "package/dbus-broker: install
dbus.socket for session bus" is about. So please reword the commit
log: say what actually gets enabled (the user presets shipped by
systemd and by other packages), and if this is needed together with
the dbus-broker patch, say it and send them as a series.

Also note that, as for the system units, a user unit with an
[Install] section and no matching preset gets enabled by default by
preset-all --global; in this configuration nothing else was enabled,
but with more packages (e.g. pipewire, which ships user units) it is
worth a mention in the commit log.

I couldn't test the full rootfs generation with it in my setup
(unrelated fakeroot issue in my container), only the systemctl calls
above.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
