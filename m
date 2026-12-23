Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667B6606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AcLdvwKJ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GyjXEGRS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AF6480C47;
	Wed, 23 Dec 2026 23:19:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d9BWuhV5Rxwm; Wed, 23 Dec 2026 23:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 57A4281046
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798067941;
	b=W9uZ+W9sBcWVxw7LbNFDUZwLxSKiaCsT1kQDE7BP95+ASvPqp9RbsloseignraZxXQR3
	 Df/xlkBsQPtH3oyeBXROC/6s9tl9oq1cgykHOpE6B245RSc5/WuOuiBtTt5e71D+6YagY
	 5NOO1DEwfgFbPgzt19kabsO+VUAQnKptppmjFhJziTlk3U+1seV0+BNhWUcwAtRKIHIZ6
	 HbGf5xP9bSzzzC+dt165q2msk94SHOyjWBsrytcEamDe9SGK59Lxy5baxERCRErGZNDCp
	 Lhcke5mkbkgS7TJZfA7UZ5MeMJ4veoNecElZFdBsALnTi4hJTTQc72J84ZhPtrJ5+Dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798067941;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eX+PCl21xLBgt2Mzs0LjExCZIsdl7dEIOC2TTjZObfc=;
	b=YHKrzJFJUVGvRQfPgEOBKhwx2SzCCCriqXamBnW6YkQThAr0Z3OcO96FLmi8+uhce4i7
	 akOasDIHpjipVgQ557GfP/c5SZNRrBYJAOIc4DyIhd0/pBHjMtKpGoUhi1kuzuL7wsLA8
	 5E2R+IxMbQjKY7Ha74BkMFwX/0h+hISeTlSTbtMGSde9VVWNIf9z2qHbKy8sH3cfkoMv1
	 Blp4EoEDlf/NIRU8huLgs/718aEiIlRBmRYDE+wAq9qbVi+kZOCMtfoRtrvoVkIKMfS8B
	 EpcpUbv69qZ1jE/5ojqZaOYLWJpT2xYa5d4dop1jvZC3f81zewwDqJBPYSXqwTpmTJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798067941;
	bh=eX+PCl21xLBgt2Mzs0LjExCZIsdl7dEIOC2TTjZObfc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AcLdvwKJYP8T1aO3Jwxizbd+z/7+sfA0xM3EuhTsV7qhQMiCkYVPLfYrjDFE+2IOs
	 Zj0rAoznm/JvsRD4wbPbEs1xH7gShx/9p1g2TO+KmMvbzJE1RgJFKfIlH/bk4Va2lM
	 eoJZRngABHCoFZXbOzhGvVVa6OKlwtvX9q1XmZZZVMxPaYTf67ntD1f0/UFn0vDGZv
	 AbwEdWekxZDFF++8GbUGXWUJbcIieuKmx9l/6nhLskWdB2FREw6BA2AHyODRGHeLkb
	 GSniaAafxRDlvre7y++06XcMyHqc+ca5L/Hgf+mD7RwQ9xA2ESXY40hidqcfXVRXr0
	 1P9mwEZ65k1vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57A4281046;
	Wed, 23 Dec 2026 23:19:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D73B3C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4392340149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_cilBXr0PCy for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 84E694008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GyjXEGRS
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 84E694008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:18:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVbjxpzvpkTaPgVbjxQrE6; Thu, 24 Dec 2026 00:18:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798067935; bh=VkoU5ws9yFoJJQQBMp6G4pF4XfCWape5bCKXmIWIPL4=;
 h=From:To:Subject:Date:MIME-Version;
 b=GyjXEGRSbosgWSAQyLhomaaKxHlmfiqMIRH3tVJdluRaKJj9XD7HsXMduWuDEPmFZ
 ImvvS5PhqJPzoaFA04sXCLo9CIuy2eyBvQ4QoPZvQ6PgwFSuIuXzAb4P2D4faLav0J
 NIKYqtDNMOmlnjr1GNNzo6EsVGrYTLvLZOqbJdNc2Ig/TAP3H64YCaV0fytDKUkzS5
 YqY0x8ODYlzG1GYtOti79Ko1mK1bT2G3UKGifNVwm6UPc1kEpDXdEWwbHMYYiMzdZi
 zZCe2iWiB6xuLzdDw0P9ktLwzhurF1mVqbd97frzdm9CQq+h/bS6LEoWIU0c2/qQ9j
 RDRxQMe0Wj3Nw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 00:18:52 +0100
Message-ID: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD6GoibOo2TYW5ycZXkJoK8wK6dFJ72XOc27WVGkkC/dZ6bNMjIbA4Ku23X7YsT7mbx287HKf0IWN9lu2cTWV5xNo19UCdoyUyvqXS2hGpgRR5w9b5Ba
 YqVI7ct9Og3K0qnekfl1oX26/D5SmtWz+2WyXd6ZVW+Ph/13Gg8/LfPBH8Yl9kg1TwdAu7F2LRuJOet6WJh0Gbk1HzqEwBpDcVOprps5fV84z9Fo0C1l6jPT
Subject: [Buildroot] [PATCH 0/3] package/libtraceevent: update BTF patch,
 backport 2 fixes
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello All,

this series updates the local libtraceevent patch for kernel headers older
than 6.0 to the v5 sent upstream [1], still under review there, and
backports 2 fixes already committed upstream after 1.9.1, which is the
latest release.

Built libtraceevent and libtracefs with:
* arm, kernel headers 5.10, config of autobuilder result
  7255c3dead9a4a90775abc58536aefa9c13118eb
* x86_64, kernel headers 5.19

The bugs fixed by patches 2 and 3 were reproduced without the patches, and
are gone with them.

[1]: https://lore.kernel.org/linux-trace-devel/20261223230235.1323490-1-giulio.benetti@benettiengineering.com/

Best regards
Giulio

Giulio Benetti (3):
  package/libtraceevent: update BTF build fix to v5
  package/libtraceevent: fix out-of-bounds write in
    kbuffer_read_buffer()
  package/libtraceevent: fix loading of BTF from kernels before 7.1

 ...uild-failure-due-to-btf-on-Linux-6.0.patch | 222 ----------------
 ...x-build-failure-due-to-btf-on-Linux-.patch | 251 ++++++++++++++++++
 ...of-bounds-write-of-missed-events-in-.patch | 108 ++++++++
 ...cept-BTF-headers-without-the-layout-.patch |  88 ++++++
 4 files changed, 447 insertions(+), 222 deletions(-)
 delete mode 100644 package/libtraceevent/0001-Fix-build-failure-due-to-btf-on-Linux-6.0.patch
 create mode 100644 package/libtraceevent/0001-libtraceevent-Fix-build-failure-due-to-btf-on-Linux-.patch
 create mode 100644 package/libtraceevent/0002-kbuffer-Fix-out-of-bounds-write-of-missed-events-in-.patch
 create mode 100644 package/libtraceevent/0003-libtraceevent-Accept-BTF-headers-without-the-layout-.patch


base-commit: 3f4c084cf1fa18ee10d0b95122aa7a5472b3980a
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
