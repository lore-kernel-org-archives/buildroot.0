Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42761606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bVAZbF6v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lRVFeXy0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F407606A8;
	Sun,  6 Dec 2026 15:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eBtiAWEP0w01; Sun,  6 Dec 2026 15:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B3EE7606AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569855;
	b=iD/x8TJjx7UxxrDkGeYYukMOjsj7sI9Q0EEgJvbApL6OhYqI4ojwIR3CQZPlPrS0PGv1
	 tycwtXIDLUY825muyPXBvnw7kfWr8UqTuuY+stKys+ZJ/O9z6TGQrqRZNCHER6nhQXM5v
	 9xXOwgqNU4AUPLQ4C7EzLf5Hlpjksxw20vaBE3UhCmPKTz4Cr3rhygUwF2g1HzQSAr8N3
	 0DRiiWpNk/6n1ktGGT3mrie/buWaP7rxiMdFdM3SJ2++ZGJX1gRzQT7G86JdKzzhLXAdl
	 /7gpYI8sYeUkHYh7aIWIoQnNHVhPSHRURDHL9oPKe7lVuJAkqCscMgqBDCuINd9LoIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EKFvp79FbKxN7rVlyCgXjpnbHEBmoUrQrgwKH8cGa5I=;
	b=Lip013Ivf28/mfD4mqLU56BUh9MTBb6e6SqL81zMRPhwJiv75k5CyMZbmn7cvfsOCzpF
	 RTyPotXMW/FDrtNki+G1d4D5lDeQSUZC5p3gZxOl7fSvTw84TkV1htwcakbQEdW8A0wdi
	 GWQN80pLw7gUsqOwtC1lDIX8D/NJWbCg2YENWU4pkZGY6+ZhLtGmH7jJftSd3XpHWVeli
	 Op2XUVqDy5MnF3YuS39s8wJyeSt+5vMWvwS3gjO3scgOGrjRf1bG54+t/Verd8PRWa2wm
	 bCgK3nFlr/sixfMiCcd/I4vyYOaEXm0o23ryrMxbYF943plEDq1+mZ6LW4vhdQsJ2tg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569855;
	bh=EKFvp79FbKxN7rVlyCgXjpnbHEBmoUrQrgwKH8cGa5I=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=bVAZbF6vf5V3MZmfjty8e7XVzA8k5e0K4d+0sd4H4kLuM5twl9yKCqkF52eQrlOsi
	 Rxv2CZ5VpCAXLECfr4el/SninvOvvN7ID11jVsi2yg0/oIEKEXDdUtABVSnLHawgqV
	 km0HnkjusnrGRe4MX6mwVUuEPrQRXG8L1W+woC1S+ZskX5PHfB8++t3jandd12BoVS
	 J81OIbngEewpdcnAsRXlLq6n77egQd3rIRmOc2gNgs6yn8QZ6uiTwdYCqsOwzEXxiP
	 HrkS6vmmWSkYoM8uxn6hkBQw5POu9Emb58flLlkVINWK173Ojls/JMPdLgEp5KB9Kl
	 irw0Mcm8D2/hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B3EE7606AE;
	Sun,  6 Dec 2026 15:10:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1368736A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 05082406B0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CPIBC_153aqp for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EE4D40595
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=lRVFeXy0
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2EE4D40595
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:46 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDswxuZGymE5TaDswxh8Gc; Sun, 06 Dec 2026 16:10:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569844; bh=MxJ5r9kpJUZuc1JibkzN+Keplr7rWxnLKIJQdfzdHqI=;
 h=From:To:Subject:Date:MIME-Version;
 b=lRVFeXy0nefAivqj9fD531Hjk+4D/VAXlJzMKyfGbUVd/fHmQ4mk5ZiHGuYhQLuoD
 6NlE6tWe55VWe9HBE1v3aSulSe3JyV5tjfI2ihTrWrijhAgY/uD7kHNv+BBF3y7Tr4
 OuLM2q4ajhi4Li1CCa3tplYYZ+0+iUaFipac7hcWl0MQ/1/xIkQEbXhoGVIshHTaGg
 WOvBEGZAFdyMLM7dgUl1RScd6hLrpyjGP4zW/YGXCVyjN7aAl5m28Nwqm/m40jpiVG
 /i7wCcRjo0yo25N0W8iSwQOwd4oOYH7TMiPvi6LnHFeBCnBwU3VkaGskl1nAhzvW13
 JbMBseStsUWBw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:09:57 +0100
Message-ID: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCo6mtYhquYJct9W9Hz9POTkcghSBRBjil/78LWsRBVqWWs5a4GHAFYVEcIEOmJpuQdlKtHApLM4uYWO8/MwjRAKau7v7zYcQlGYQw3ClyShVVRMhGgC
 8UOTnu8a8bbccufjR+CqhZLzTf2lXmmdLErjSYoCg5TRjjSTFrX/vJAEXQzlR3J2/dQlHGTiTjmhsyq5JmWmQsqvwyT9MHF4AC/O+LYu/RtU0rh1GlyZuwd+
 cc5fmWQT2+zWWbjdbjEsHCzCBnotLyuyDG9K8WQwtGBkEy9yBeASOPsJKxFFtmEBFix0z9TANNtsT/5AAJnGM6Mp0PGvYGU8ovIZ5z4RtLcO8TFW6uURt18d
 /7mz9vlNpQ6bYdA1HvxvO7exuW9QN1iZH2eLAgId+Lq+Y88LcYmFzBjvw24fwjIQJzhD0DUG+Qnbp1U8I6ybikcqE8Qs/R1V59mYcdxx6YjoYQDX228kuhOC
 sLAHpgKJqO4ATQ2oO+JKQ6G3AwvqQUbRDZYT0fYj11rq2KeRdMZ0oFcenS4A7QyRWvZcoB7KlViJWtZx9rXdNWia1a+RwlcsgRR9cTsie9ae/5zR0iQIv9Bi
 3d82VTo3/QMbhjE+LDKF9hbzUMXCFbC+PChNmSCxfKKtjpd9dHZTU0Ot/YghFYroK9jwkidVEIHW+aCtYaoEh6FOWymH7Uj1CqfH2c0Q0Feo5aV97q6bh968
 XBrmmLG7mieKcQHiG+QjEy60FK/7bDRWAKzTYpARu+RNhAvrWvil0Uj8Z+LHVSwEUHHbJxCVppwqypnabl8jsInCLn1mL1qCvR6nZILraZonu+R3qmMHMEHv
 pMzZ0JGUj6PLBiOm/FFnXgxZcMbqTK16gTbL2AX24IJRg/bQn6rrJ4TFhtRbUcTp+xGiEgthxdTPaKd5p5Y7wyi3hQTllKFq+dIZr3ZuO8tgBk9TVrLji05A
 8OLJsdYMcCk9eZuxe73/dKHorSTJJ8LLQvsQjrMhF8QThkK8vCZbwbIjv2kpXLpmv44py0gf9wjxbUrD/LFfvqn3Nq81PFmmvFhHSf9ae32kQ4L5y2Ym6Y4f
 DQdZPvlcVF0iGAjYxP14oPoqRPCWoB1XbIDwsBIN+G/z7VjnvMANI6J+9SM8exlQBaWtdpGpbfKBb8E7aR4rs3cfEvh6rNG/1cycnejxHtUmIx+pVaumcWNd
Subject: [Buildroot] [PATCH 00/45] genimage.cfg: use IEC units in comments
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

this series is a follow-up of the one that added check-package support for
the genimage*.cfg files[1], that has been applied by Julien.

In the review of that series, Edgar pointed out[2] that K, M and G are
multiples of 1024 in genimage, while MB usually is 10^6 bytes, e.g. in dd,
so using MB in comments for the same value is confusing. Edgar proposed to
use the IEC units in comments instead:

    size = 16M  # 16 MiB

So this series converts all the comments to KiB, MiB and GiB, and makes
check-package require them.

Patches 1 to 6 use the IEC units in the comments of the files that have
been fixed by the previous series.

Patch 7 adds 3 local patches to genimage, submitted upstream[3] and not
reviewed yet, so that genimage follows the same convention as dd:
 - K, M, G and KiB, MiB, GiB are multiples of 1024
 - kB (or KB), MB, GB are multiples of 1000
 - anything else after the suffix, that was silently ignored, is an error

Edgar's e-mail is about the comments only and didn't ask to change
genimage. Only patch 45 depends on patch 7, since it documents these
notations in the manual.

Patches 8 to 41 use the IEC units in the comments of the remaining files,
templates included, one file per patch. check-package didn't check
genimage.cfg.in and genimage.cfg.template* since they contain
placeholders, so these patches also fix their coding style according to
the same rules, using the long partition-type-uuid shortcuts (linux, uefi)
that check-package requires since Julien's changes to the previous series.
Patch 37 replaces the U shortcut that was already in
board/qemu/x86_64-efi, and patch 41 handles board/phyxbe/tess, that has
been added recently.

Patch 42 updates the examples of the manual to the long shortcuts, since
check-package now warns about the single letter ones. This is the
follow-up that Julien mentioned in his review[4].

Patch 43 makes check-package require the IEC units in comments, so that
.checkpackageignore doesn't need to be modified. The values of offset and
size are still written with K, M and G.

Patch 44 makes check-package check the templates too, as suggested by
Julien[4]: the placeholders don't prevent the checks, as it was already
the case for the genimage.cfg files that are templates, and all the
templates follow the rules after patches 8 to 41.

Note that patch 7 changes the meaning of MB and GB in genimage.cfg files:
64MB was handled like 64M, while now it is 64000000 bytes. No file in
Buildroot uses them, but external trees may do. If this is not wanted, the
third genimage patch can be dropped, then MB is an error.

The generated images are not supposed to change. I've verified it by
running genimage 20 on master and the patched one after this series, with
stub input files and stub filesystem tools, a fixed random seed and the
placeholders of the templates replaced: the images of all the 139
genimage.cfg files and templates (symlinks excluded) are the same. No full
image has been built and no board has been boot tested.

check-package gives no warnings on the files modified by each patch, and
on the whole tree at the end of the series, templates included. The unit
tests of check-package pass and make manual-html has been run.

[1]: https://lore.kernel.org/buildroot/20261130095702.2521737-1-giulio.benetti@benettiengineering.com/
[2]: https://lore.kernel.org/buildroot/b6b3d74d-456e-4452-8dc2-bf87991a93bf@grenoble.cnrs.fr/
[3]: https://github.com/pengutronix/genimage/pull/349
[4]: https://lore.kernel.org/buildroot/db741ef002dcbd28401ffba65fd58e6c@free.fr/

Best regards
Giulio Benetti

Giulio Benetti (45):
  board/amarula/vyasa: use IEC units in genimage.cfg comments
  board/grinn/liteboard: use IEC units in genimage.cfg comments
  board/lego/ev3: use IEC units in genimage.cfg comments
  board/orangepi/common: use IEC units in genimage.cfg comments
  board/pc: use IEC units in genimage-efi.cfg comments
  support/testing: test_grub: use IEC units in genimage-aarch64-efi.cfg
    comments
  package/genimage: add patches to support IEC and SI units
  board/bananapi/bananapi-m2-berry: use IEC units in genimage.cfg
    comments
  board/bananapi/bananapi-m2-ultra: use IEC units in genimage.cfg
    comments
  board/bananapi/bananapi-m2-zero: use IEC units in genimage.cfg
    comments
  board/cubietech/cubieboard1: use IEC units in genimage.cfg comments
  board/cubietech/cubieboard2: use IEC units in genimage.cfg comments
  board/freescale/common/imx: fix genimage.cfg.template coding style
  board/freescale/common/imx: fix genimage.cfg.template_imx8 coding
    style
  board/freescale/common/imx: use IEC units in
    genimage.cfg.template_imx9 comments
  board/freescale/common/imx: fix genimage.cfg.template_no_boot_part
    coding style
  board/freescale/common/imx: fix genimage.cfg.template_no_boot_part_spl
    coding style
  board/freescale/common/imx: fix genimage.cfg.template_spl coding style
  board/freescale/common/mxs: fix genimage.cfg.template coding style
  board/freescale/imx8mm-evk: set partition-type-uuid in genimage.cfg.in
  board/freescale/imx8mn-evk: set partition-type-uuid in genimage.cfg.in
  board/freescale/imx8mp-evk: set partition-type-uuid in genimage.cfg.in
  board/freescale/imx93-evk: set partition-type-uuid in genimage.cfg.in
  board/friendlyarm/nanopi-r3s: set partition-type-uuid in
    genimage.cfg.in
  board/hardkernel/odroidc2: use IEC units in genimage.cfg comments
  board/hp/9000: fix genimage.cfg.in coding style
  board/in-circuit/icnova-a20-adb4006: use IEC units in genimage.cfg
    comments
  board/mangopi/mq1rdw2: use IEC units in genimage.cfg comments
  board/olimex/a13_olinuxino: use IEC units in genimage.cfg comments
  board/olimex/a20_olinuxino: use IEC units in genimage.cfg comments
  board/olimex/a33_olinuxino: use IEC units in genimage.cfg comments
  board/olimex/a64-olinuxino: use IEC units in genimage.cfg comments
  board/orangepi/orangepi-r1: use IEC units in genimage.cfg comments
  board/pine64/pinecube: use IEC units in genimage.cfg comments
  board/polyhex/debix-model-a: set partition-type-uuid in
    genimage.cfg.in
  board/qemu/x86_64-efi: use IEC units in genimage.cfg.in comments
  board/qemu/x86_64-efi: use the uefi shortcut in genimage.cfg.in
  board/raspberrypi: fix genimage.cfg.in coding style
  board/sipeed/licheepi_zero: use IEC units in genimage.cfg comments
  board/stmicroelectronics/common/stm32mp1xx: set partition-type-uuid in
    genimage.cfg.template
  board/phyxbe/tess: use IEC units in genimage.cfg comments
  docs/manual: use the long genimage partition type shortcuts
  utils/check-package: require IEC units in genimage*.cfg comments
  utils/check-package: also check the genimage.cfg templates
  docs/manual: document the size notations of genimage.cfg

 board/amarula/vyasa/genimage.cfg              |  2 +-
 board/bananapi/bananapi-m2-berry/genimage.cfg |  2 +-
 board/bananapi/bananapi-m2-ultra/genimage.cfg |  2 +-
 board/bananapi/bananapi-m2-zero/genimage.cfg  |  2 +-
 board/cubietech/cubieboard1/genimage.cfg      |  2 +-
 board/cubietech/cubieboard2/genimage.cfg      |  2 +-
 .../common/imx/genimage.cfg.template          | 53 +++++------
 .../common/imx/genimage.cfg.template_imx8     | 53 +++++------
 .../common/imx/genimage.cfg.template_imx9     |  4 +-
 .../imx/genimage.cfg.template_no_boot_part    | 24 ++---
 .../genimage.cfg.template_no_boot_part_spl    | 36 ++++----
 .../common/imx/genimage.cfg.template_spl      | 63 ++++++-------
 .../common/mxs/genimage.cfg.template          |  5 +-
 board/freescale/imx8mm-evk/genimage.cfg.in    |  1 +
 board/freescale/imx8mn-evk/genimage.cfg.in    |  1 +
 board/freescale/imx8mp-evk/genimage.cfg.in    |  1 +
 board/freescale/imx93-evk/genimage.cfg.in     |  1 +
 board/friendlyarm/nanopi-r3s/genimage.cfg.in  |  1 +
 board/grinn/liteboard/genimage.cfg            |  6 +-
 board/hardkernel/odroidc2/genimage.cfg        |  2 +-
 board/hp/9000/genimage.cfg.in                 |  4 +-
 .../icnova-a20-adb4006/genimage.cfg           |  2 +-
 board/lego/ev3/genimage.cfg                   |  4 +-
 board/mangopi/mq1rdw2/genimage.cfg            |  2 +-
 board/olimex/a13_olinuxino/genimage.cfg       |  2 +-
 board/olimex/a20_olinuxino/genimage.cfg       |  2 +-
 board/olimex/a33_olinuxino/genimage.cfg       |  2 +-
 board/olimex/a64-olinuxino/genimage.cfg       |  2 +-
 board/orangepi/common/genimage.cfg            |  4 +-
 board/orangepi/orangepi-r1/genimage.cfg       |  2 +-
 board/pc/genimage-efi.cfg                     |  2 +-
 board/phyxbe/tess/genimage.cfg                |  2 +-
 board/pine64/pinecube/genimage.cfg            |  2 +-
 board/polyhex/debix-model-a/genimage.cfg.in   |  1 +
 board/qemu/x86_64-efi/genimage.cfg.in         |  4 +-
 board/raspberrypi/genimage.cfg.in             |  2 +-
 board/raspberrypi/post-image.sh               |  2 +-
 board/sipeed/licheepi_zero/genimage.cfg       |  2 +-
 .../common/stm32mp1xx/genimage.cfg.template   |  4 +
 docs/manual/writing-rules.adoc                | 30 ++++++-
 ...iling-characters-after-a-size-suffix.patch | 48 ++++++++++
 ...-util-support-IEC-notation-for-sizes.patch | 68 ++++++++++++++
 ...util-support-decimal-units-for-sizes.patch | 90 +++++++++++++++++++
 .../boot/test_grub/genimage-aarch64-efi.cfg   |  2 +-
 utils/check-package                           |  5 +-
 utils/checkpackagelib/lib_genimage.py         |  6 +-
 utils/checkpackagelib/test_lib_genimage.py    | 55 ++++++++++--
 47 files changed, 450 insertions(+), 164 deletions(-)
 create mode 100644 package/genimage/0001-util-reject-trailing-characters-after-a-size-suffix.patch
 create mode 100644 package/genimage/0002-util-support-IEC-notation-for-sizes.patch
 create mode 100644 package/genimage/0003-util-support-decimal-units-for-sizes.patch

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
