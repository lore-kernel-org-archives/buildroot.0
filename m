Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE051606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pmdH+jeO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EUWvqleh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD5D260AC1;
	Tue, 22 Dec 2026 18:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWKN9R5crlDJ; Tue, 22 Dec 2026 18:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED83360A93
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965673;
	b=Lq4887KhilIstEkVNVaI54fRV+Oh5o+CUBl2J87WdRwJjXBVc1de+/t5dN25my97PpCw
	 mijqXOXl+RqUWQRDNKTr4cSdr0r0k731+OAzjzernG6WG4ERGTaud7QURgoBArZAXOGij
	 mInMrb7YFgTeKCnzCrMEiPoJMDpnO3GDxFlRGe+2O19AeTfiFMoeFB6jn6b2aHdi8DRsj
	 j3pVdfh6AD5gb2drIaui/FgEKAeSe9huQHFr8LW6emJG5aMdpV+5tW11oSGOQHT+sk2LV
	 I0/V83GeRydPnPT1oOEruS/iZljsRcKjejzgR3juXZwd65JKJhs+PSLd3kDdsXe8opQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GK5fh6727a+zdGxjJALG2VAcG4NNe/mIzLQFErdd9Ss=;
	b=atq0apiyPDaGuSq7dgiE3DYhiMiNtKKQgg/H0rWKJIOPM6n21ch4HGdKR6X2Nffyy5Rt
	 LVGX/LBm26yDM7pdZjExDD2Xl50j+ajeV1kyc2C6M9p39KxmkmQZCbSrRlbn6azvn5hEJ
	 7gBxg2HjsbUR2VEOTib7qs6jiB3NaGOjbs2k5n8p+Fjo0I+VFnaVnNv0hL5RjC7PTGjo5
	 7Sdnd8H4vxhexmf6tc53msQNwT/2CMXFGJDHv4A1QjV+SL2rKU4v7GLDPR8DJVR38eMqw
	 Vt2aOpqnQoImRbM92snz13cw19Ats87Q1X1VDeJXzjUKfLpSJod386srN/f8x44smJA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965673;
	bh=GK5fh6727a+zdGxjJALG2VAcG4NNe/mIzLQFErdd9Ss=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pmdH+jeOFiNk6O2gx3F0exf/N4SJYBpdItRQ4XjFtu2ZvqOpD09+LQUMuEoymPE/b
	 IbiQ3CFxxe7bxOK5bXgLI2rnbHga0vbUQZUno/F5gWIiBUPpCdNZwMpz+b5xlX0Ru/
	 LqiYtAxSyMu5V3Ar63l9OWAKUXE7NMbd6Y/KXHBDjOeTVNbAvXVvMpaxD7aCCpOTFh
	 vW8m9MknSdfVW9hvNwILeODcju8vutoP7seCl6/IYSUd/v8GKNVk77HAbiBZ5V6TM3
	 NgbkKSm0SZsOGlKNj7MLr6QPC/fsoE0rUtLja7iAcvXFPnbE2kCO2Duly2IjvR/oDf
	 fZzqWFCNGp0Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED83360A93;
	Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6477C3B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49EAD40198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EJo0ka0xpbu6 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8258940098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EUWvqleh
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8258940098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50GxQnRDW4Wdg50HxeVrK; Tue, 22 Dec 2026 19:54:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965669; bh=TyqL/K0KER3UmKn0i5yiregj1uZeH3zAjLhFJTOF9HU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EUWvqlehfAkbTCRJI8czCNn0EOCb4eTvTcl0yfs6rq1mKsnTilDRTi5qS2UYgXeNt
 0hJZuc9U0ZdyUX84nKN6Nt9bm88RR6JA1hHVfEpJRq3JEFdwVduB2TKSBgnb0iZ09V
 GoCBEHH/6krOwWE5yjOGZBY2ewXeYHHFKwjSzPuFXKqiqara9CAA8w5YwxTX3OaNZA
 xCMZCjyMFiNV66P2c0ao88Q29Jc+vNZZnkWnYHwrrc/utxJ0kuH0UZZS1ZpxRRRAPs
 rZR/rBw8RXZ6WQ5buHKInuwSwhYFzo2t0V3w6O4Ad/UwvW8V8jUCxFhpzCR9lT0jQ4
 CvLkYjEKtQ2ew==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: wbx@openadk.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:28 +0100
Message-ID: <179796563092.3605261.7594158940672167853@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aYM5FlILmzX3apKt@waldemar-brodkorb.de>
References: <aYM5FlILmzX3apKt@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH3Gkp91L+S1XSgyJOqC2GrTtGzEEl44Bc7mAURDq8WgHZxkmZUEp9w5GKIxHMBoPnQBGyJeaTIbmSPgh0lPAIMhuKZ4URIZYHABf0T+73vJm7paTE7F
 uB729G37R67QzlAj4CDiNd9Gn8gr2bjTe+GdU0aIaN1Do3UnYoR9kU8+jLYmwV76J8gbYz+WEZWr53RLDSSSe3RmeLL1jgPr9xwFFPnQAgwfVjrKw8kmycTJ
 sad0pmeYO+iepMekfT4Hww==
Subject: Re: [Buildroot] [PATCH v3 4/5] package/firefox: new package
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

> +	select BR2_PACKAGE_DBUS_GLIB

I enabled firefox on its own with X.org and Mesa GLX on x86-64 glibc.
olddefconfig set BR2_LEGACY=y. Commit 1661298bbe removed dbus-glib and
the remaining symbol is in Config.in.legacy. The build stops in
Makefile.legacy.

> +	dbus-glib \

Please check whether the current ESR still needs dbus-glib and update
both the Kconfig select and the make dependency. The recipe should also
explicitly depend on host-python3 for the Python modules selected in
Config.in.

> +Signed-Off-By: Waldemar Brodkorb <wbx@openadk.org>

Please use Signed-off-by here. check-package also flagged the
indentation in firefox.mk at line 42.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
