Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452EC606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MrK68Y1B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MpbhccfU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A27D80F9F;
	Sun,  6 Dec 2026 15:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x6c2I3bk-577; Sun,  6 Dec 2026 15:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32F9F80F8D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569851;
	b=DyjvU88jsnzUBX9qKnUpWD4Vfwh1i0MjAiGGyzuUI5aC8Aua5qaj840iVKDmrOJBFPNg
	 iW3nxChsf1QpSck6qNxx1vTu/aW2V5GwLo0eF0bRhRJIz5/Ht42d6wuPpBKL77aNAVcto
	 CgTWB++NUWVDjQPHXGbE6owzHC1Nlv+k6l8OiAIAsbG1FX1iJM/8UkuQuhCHhS/M+pVMa
	 9FZSqFSfRUEinsGsYyR+jfBwN6fjTOINGzsDI/wya1+w9+cZQ0HDK9ildhFoY9FMojYHW
	 nlo0Rs/LednaRqniJ1WeaoJG+qFMkWQYZLmDz8ozIGycLHAl7kxVtAmQ4Hvb61Xuusg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8IbtusQLCqWlpUZDIhqXc8dyBcub63eUqt4FH2nqoSY=;
	b=i6VBf+QbsQTAC4hlqS+cN6smGdPyT7IQsmM/47z7jUAi4MrqvTD7th6DUap/HrpB9zq/
	 Tz2w0h7d7tohudIUCvfeGBMXyN5jv4q4CKDqFlVa8fXkIYr3g2lp4Ts+ChdRMa9949dR9
	 HFuGTFlE+V8do9XAxEakMmQwrPByf7n6IaNB2xtyioSF9Zxic2AwsMt0zsbVSszAadye5
	 38VeUHbyP3GcmxvfIfRP/xGzV3ceyVpgj8x6Lzkp0SdT6WYJYeg7y0hkxHwRXn0/MPh6a
	 FxwmEaIrRBtg4xPoylN1vMSqirRiwE2OdfVcTpvK7VBTZyKg3BsA/7FuUyo72JcSm4w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569851;
	bh=8IbtusQLCqWlpUZDIhqXc8dyBcub63eUqt4FH2nqoSY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=MrK68Y1BSiX2nKZm+omldFCtOKruguyirG6kfc3subQos5luNF0VewKFmg8rNmIx8
	 MPYF1rGfx97TcWHqbOtbVmlLzXebJFzPIkk8a6LJRTbWYG+4ggqV7+wKC5O9KLcs0W
	 RXKD95up+lp9autFkDp8Vn0VXooBkeroWJ21jl+wnCmK+Tw8i6E1w7obK4UxIuhsvb
	 U4eQnTbQKv5rXiLFhFv2zTbqpa0wyC4OFNTud8NBHR/NjIZBbWlXhba1D8bNppjlNf
	 L3Uq3wPX63BbOfdc1U9cuQFbLEHF0ISDPnc9jGjkDFKYohNZkbU4inIQPBOFhcoa3H
	 W4Yn3h9B0lbOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32F9F80F8D;
	Sun,  6 Dec 2026 15:10:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 413CC36A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 333EB400D7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fNTOA8h6uEK2 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2E80640024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=MpbhccfU
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2E80640024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:46 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDswxuZGymE5TaDsyxh8HA; Sun, 06 Dec 2026 16:10:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569844; bh=BCjuItYWyzgMwKqy57jTykBvpi86wxQ7UNUQQj6uXNw=;
 h=From:To:Subject:Date:MIME-Version;
 b=MpbhccfUMncG3wQaxc4af8XcazhoB45YErHL1ZZRgSfH+NjAh/x85+B1GsqX4vM2+
 2zjEmF7830hYYG8sK3BM1xiWO5DG9Uh6XfjF2Rac92XQu8gmC7312CDFm8D0bFco/N
 F/FovaodjR0nd2pfDS0YmAx0piHTqXPKb6EagqZVT9N5zyvbXzekgw187bYkbwjhpn
 0+KEqVrtki0H8VlelVIttoanNWItlj/s0MCAyQDqV7+ROEzsNIUuPVNDKiAoJlBWAm
 Ji1rGpcgrwbiD95NaUDX45Caas4+5dxTaO1qMyCeh/99fU9kOqR18j4SkO2+mi0J6x
 nhwcnVtTesWlw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:09:58 +0100
Message-ID: <20261206151042.2857855-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 01/45] board/amarula/vyasa: use IEC units in
 genimage.cfg comments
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K, M and G are multiples of 1024 in genimage, while MB and KB usually are
multiples of 1000. Use the IEC units in comments to avoid confusion.

Only comments are modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/amarula/vyasa/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/amarula/vyasa/genimage.cfg b/board/amarula/vyasa/genimage.cfg
index 96237be11e..104658ff56 100644
--- a/board/amarula/vyasa/genimage.cfg
+++ b/board/amarula/vyasa/genimage.cfg
@@ -12,7 +12,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-dtb.img"
 		offset = 8M
-		size = 30M # falcon mode: args @ 16MB args, uImage @ 17MB
+		size = 30M # falcon mode: args @ 16MiB args, uImage @ 17MiB
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
