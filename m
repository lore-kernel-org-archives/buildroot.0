Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86794606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MhcQqlFf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=k7wOqhQ8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2746080BEC;
	Sat, 26 Dec 2026 21:51:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vr668BG5PpDE; Sat, 26 Dec 2026 21:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BE63D808E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321914;
	b=X4ACR5kZ/AM+NqxkxP9HxJhTI1UmaaRIA8XJuyydaja4fkOrmuiUNrnmuaCwNkM6gQ27
	 kfsg4Pos9JhDfVaNCB7j1DsxECYOKIzMLRbWknOTg8qhdqz9dRCfE4OhHSx8Nw15TOmpf
	 6Uoa7m5lc0oi56A68885yYMpyrr1Is6mwBaAXXgPaQVzZ1O0eGfDmSuN19PsQgUAZA59D
	 llZRXMKUO7ZE7uCF78MjTjps84UGJFYydBJtzCZjBku3EV4rc0WA086nBfDehLnqtauRp
	 U7v3SqM7a6xHV8ZPkuyXdJpU+1y5l9DiIrMhBXw+MY68V8e4XLaPUzZyzbNCOWnOreg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0pKOyRLJMKHFniJZpFUniaZtXad3waLfpPou4DOolOU=;
	b=fWUHemDkMiPsR0n/DCC0aTF7lg5Qkw9eCcz80CNv5X7vb3Alg7LoQd6HYA5F8aVdBi1s
	 KU3NyfCVGitAfHwyw/M/cnrgl29hGuLL80chsQBpN7M0fXhqccazLNLVU722Obka+Me7p
	 lkeXau2DOFwXn82LPe8l4vs16wwbxHhzRlFLk9hxVE4zEi6TQmeTZ5C793WiMJuZ534Ja
	 dhqj7ypBDkdlMnzCxh5bXZXgkPbHKantrCCJBoHm900H03O3Q9UDxTdR1PJrb2jDlro/C
	 +nDx2rh6NXD0a5ErzLXt5hJs+OrHvBkvVo/HUwX04tTMFqadi26mijGPj6P0pGwADUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321914;
	bh=0pKOyRLJMKHFniJZpFUniaZtXad3waLfpPou4DOolOU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MhcQqlFfSJcAB1Fj+lConVoMaS7RrXUlM/Rn9sJbt+IRYvBU9NWK9lqWdkGUNyDOw
	 rIyuymaWan/KspgmGRayzFIuC3SJ20HJmGmH3Z+5VYlA+4XoAwHkjSfReQnJ4jjdSU
	 Cqv2gIm79uCvEH3b8MzdPAw1jlW5xrz+7PPTtYUkbH563z/ExhiPeQ9c2X1FVUfSOD
	 nbXZsxYw1OtsSkkQotwDrV1bktrO//FfxiF1gue90rnIK9CClC0zitCllVTDEJ4jxS
	 LUFKnu0Dcl6d1jYCsdDuL2vxx8GdME3UKh4nxypCC0xhdikpDT1k6hiJgjFZxUv5a7
	 XybdjLWmODTFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE63D808E7;
	Sat, 26 Dec 2026 21:51:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B38102A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:51:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 98F5A605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3_N20b1Gu0Xf for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ACA1B605F9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=k7wOqhQ8
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ACA1B605F9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:51:49 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hZg3xAXNIct6mhZg3xJPzl; Sat, 26 Dec 2026 22:51:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798321907; bh=+bb9peYRctiCEB34H+J5TM796OI0R5SfQTSbCkVHZa8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=k7wOqhQ8EdkW9GJrcEvtUtlhq7Nxo4iT+idJgk62ZMTxgXK5t7gmj5hZA5lw06fM9
 bVPdrCQ4rgdCMmrdfcL55U1JYPaaa+TYWoNAsfLWhpErznH2skubcS+UsINt7x/IvS
 s3fv3nO66lgVN7bTgTG8OTE7woYagW47kOpYGY+wYEBS895RjHB2CohA44s4TWmdAh
 aBFjBm3wSU1Woqwz5OGAdCyW+nSkfSH79ccdJA0o3nv8rwIVYf8m5Twsm7ZFDBo5R5
 Zan44yG9uy2X9TeuoEKTtvGZsX4jc4zfEV8z6flZvkpbsD2pQJdY99TraxyRL9agL7
 EHuD9rezXjX1Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Sergey Matyukevich <geomatsi@gmail.com>,
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>
Date: Sat, 26 Dec 2026 22:51:47 +0100
Message-ID: <20261226215147.1025381-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHRJV81DnW7PBgnQdxDQISLxOcVgFYVtSWkyKSa8xmdCWWRGHEx0UM4b7mNO/LTE2tBy0jKynVXQFJ+y5MAZriXehJjrYUQ53bz1NRBO0ySyzb9qMo+P
 us/RiB1flkYS7z8YTNumvVDfLbQT67/jHdlKwXRLw2Vn+c3g9ml6sdKwMM3WIjQwJWN3nqAXheI5X4zs9sA2p64/ltwpKJXugOykovPf5KSbbUHA9cW5lJR0
 4k/1vmxWscz9mMg3gcV7FBO2Vr7Clq6iX71h7p3EK09xpqEN8K/36GHZvKslQJBeeSXaof1Arue2utwZjFwljFZcjwUYLWSlrzMjz8BN2s5Ro/0bLjxL2clK
 p6ePRdMmpDsKplBLlDXecIJoZPzGNFTprKzEOcRg49ioraIbEEXjV7k2fhFte4DatbJ+SCpRDQUW2emoRERHNfsWqzWrvNbJxF6axZYfV8+7+vm5Xko/HiWC
 VYW8AXtRIvcrMOo8mwhvgTYTlTNJvMtnrm/1z9q2uVDG1liIghGW8cp4ba7Yg0k6rLGTVk10BG4ZJ+jSUc6IqbEy3ZdrCZfKCNxuJR1Izht9TwT+tjNvqs+Y
 oJ0tYlJLqeURiucK+YA45UjZJMYHn+qq0NCv77zHoE1exzI+QM6h0zdA+vYzWQk1wh8=
Subject: Re: [Buildroot] [PATCH v2 16/19] configs/sipeed_licheepi_4a: bump
 Linux to 7.3.11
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

Hi Angelo,

> Linux 7.3 is an LTS version, and its device tree has the Wi-Fi of the
> board.

7.3 is not an LTS: kernel.org lists it as stable, and the latest
longterm is 6.18. The bump is still needed though, as 6.18.71 has no
Wi-Fi in th1520-lichee-pi-4a.dts, while 7.3.11 adds sdio1 and its
wifi-pwrseq. So the maintainer could reword it while applying:

  The device tree of Linux 7.3 describes the Wi-Fi of the board
  (RTL8723DS on sdio1), the one of the 6.18 LTS does not. Bump to
  7.3.11, the latest stable.

The hash matches kernel.org's sha256sums.asc.

The whole series builds for sipeed_licheepi_4a_defconfig: the built
th1520-lichee-pi-4a.dtb has the wifi-pwrseq, and with 17/19 the rtw88
SDIO modules and rtw8723d_fw.bin are installed. I haven't booted the
board.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
