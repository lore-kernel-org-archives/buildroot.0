Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6259B606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F8zgUtLi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XwQtvdKT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B7AE80F8D;
	Sun,  6 Dec 2026 15:19:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ehIBBHYEhQ4d; Sun,  6 Dec 2026 15:19:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6102E80F97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570366;
	b=lv4+G+wxmAvJH82w8hG8sPlX7n1vT0cBaESIgBytbDaLhpNtJXUsMCjBEJSycu98PtFQ
	 vad1XYwopsFLB5HYSbJXm8BkyOtwikc3lVbuy3aP6Ax7tWBcilUC3Ux7S8f4WqJHHxknb
	 5uU/HpP7eHPnsYdOTcG2H/koxfnelGNnsmkffIu2kEyewsQbpDlk9nPmDBzhe84k8q78P
	 B9dW87xWsM9a7k/8BC1s+fkF8WzQtCpuQSUOxnWuMLBQiOfDeqtGGYvqMUHnUCeesmTU8
	 40jhueCQI2i2Yx4s/7czzCqUv76MehYzJGuojB6/4tkBDDyQ6hfHlP9+xo8HF2cCWHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570366;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dPA1lbm6f59s35aifdajSHLUXoMrCB/NFewd3mBdKMY=;
	b=LHyDiEbLe1nkyxLWxvIvqjl6m889DWJFFw0BsaP00A4ww1vb3k7AVVVFGtI9A6ooDEJd
	 ihEMfUCQip0/BngCv0uMfMeFgNPSIoq0ymxDQ1CuCLl5GBAWoKPbwTFuQa0i5zWpB7e3p
	 XnpYex7zHDgz4j4Y3ebmAkrKeftfiUKyv2t7scXPy/JWbMQfV7N2cPE7ApuBZCEL0BC+D
	 QxPBEaQKzYtaNVcru1LA/gx/ovTJ0lBBM3dkvIojUW81rFUObx3KakJlNo22x/xzwQkCk
	 i+G6ed3yrbqak0MIRK6ANCEqbDJtXEr60H/TXqbYqcZEK5fiQyDf1ijKwKFHFUUK1og==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XwQtvdKT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570366;
	bh=dPA1lbm6f59s35aifdajSHLUXoMrCB/NFewd3mBdKMY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=F8zgUtLi6cZYw2/3sQ56lEYiD+O5+Uzsq99uCR3R8FMj3fK4f1kSXc+2p+kFnwM4V
	 fQjunQUz7VOm/ksdXrJiYrujiF/+Tqo/o6NqMBznSiiOanI2EP13g22tvnm+uwYXxf
	 tyuGtdvN+SJZczrd7a2cxjLl0VMUYtQw4R3ypqTjIHenNTsSU1N0aTPIu7p7rzTcp9
	 o88m90ktdHTs+Ucao9RTcPmG8wCBNYENWZk8qHU75X8b65czEMciRXt4IwnP6sSk38
	 19WifWZb9JL1Go5egvXGJCh71pjwiHlghIFpqZZyhv/q8p0gr5zRHrh5bLHvILdWbG
	 NnDAcs9osiYWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6102E80F97;
	Sun,  6 Dec 2026 15:19:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6971C2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F75B80F8D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mjuLkXOhvJX2 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6AB9A80F97
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XwQtvdKT
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6AB9A80F97
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE1HxucdqmE5TaE1Jxh9AJ; Sun, 06 Dec 2026 16:19:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570362; bh=G1nK2Zu2dRq3sT2rDla8lT7CAHPBNex8S/bUbwdWeZ0=;
 h=From:To:Subject:Date:MIME-Version;
 b=XwQtvdKTVf3VY+LrfEBuRT1dAAFDcvEIeoykQJHgvWT0bb1uG5Zz6GXoj8mfEX36Y
 2FiCg9spTAKPMiOmyKlOmFyYEFLBZqzXlAA3RpMKvLsDwkdU3Byb5X9kNLUMmkbADV
 UsEPtFFL5pbZvlgoYjBLvDHrgWQfp1KTZHYtgOujvLQHezSSw1WCZtR0ZbVirh0l+n
 tETKikHsvwPw/F2J0zNvE0t3MswnggzaJMCDrK9bPbzmuxFkwNdXuxIpcCHohzKwOV
 d+cH/5DIS0rQecWP/s0meB/fJZ+fyh1zBkfu1ZqHHlFXdIODTthu3yqay+2XmZEnrb
 Cbge0nIMtNlig==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:19:19 +0100
Message-ID: <20261206151919.3238254-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIxK2ggnVi+RLDak+de3oNdPnUyU1e1kFIKiQUyRIy4D5FXywHSpGAHvsJP0Tw5M9lTzGQ4XEP4Ic0sVI+vJUypQhPN9BK6lkDyOvb9Vj/4rCaz/LPeH
 JGXgTk/Y+huJF2gfHl/20nH/PnOePvtbnR7DZ2U0Og2ca7oKPG4foGlrJu+N2gvg/MkddqK5nzoZjL8P7WVZEzgo5Sy8f4fTM5mCS+EK9bxSUvAGpK30qOKn
 CTlL3NqzkJePkzb0XZh2aD0ahVDZEC9h2UZHvTVkFuLg0uLm4K4viq6ITZaE/tjSkHaagLCP4K7KMjJlVyhyRvXfOwyvpDNsi7IuzD+vtummSd0PtzinQJF1
 nKuA8grIIiln/X/K9UtnSZAkx5/VCxmAVLd58HKuW2/glUguikJMI2O0F2+G2YhKiAlRo/1g0N3iIIadchOHZTpHPROEbu0lt00xlNMfCKDl3+mrRpNaN3vs
 OEhwXr9Lty7OWmy/1jLAlKXDLlK+3l0q7Jm7umXORQX7Fv/4AlfUziCJZY97cmJY2exz6+d/eeDk8zuVeBYVr+i/OH5cyUOLb1/kFUNLIIhUXqnehzwPOXkH
 dEU8ZoP9gF1yGn4SP55cKeScGE3ILX/jQi9CRs2lKOOxew+ztvhh1VovOrBNOVrSjUSwRpdPul2Ce9ifc9zbMeeeAvK/f+JHWfFcIBWTY9yQRaIn73Lfj6Lk
 RVFd+wNgXAonsdO4mjBSqCfzS6f37ftcf+zLAuzWJy+QHepcBO+siQKbBJ9XmEjfqMVBPR22uKPBV8+7+wsE7IuPhUEhgg3dC2tHDuh7wNkGg1uNoy98dAjf
 teHHJ/78rk+AG2ROppPykUoBXpMlLoNFnnNparc+qowe3Dlu7yPJHDyoaw+ojcbgWloNIJ5SLiQ/G1ZUovRmZWoXa9zFdo7mgHWjV95aBG9PhPD78WmXgWVS
 nSLMdO9IZauZTT/uWrbBRU3S54kKoOkcfjjo9xbIyRAEJbNrDc1kdpZOfzeXYNcc090e3qFzYZoXy94ZZjea5vHybAw3di5aR11hntcBI1R3hLuUpY4PIXZp
 3KzyJ4ep63Z1eZhQMK3vuB26xwwthn8++N+m7u2PSZggct3rX9qk/QG5ub3wnsPBYVPRv5NqwJBE7F7vd+gtG7NS0r2N4XlOKUd2bwbDo1iX28EUycyfeWv0
Subject: [Buildroot] [PATCH 45/45] docs/manual: document the size notations
 of genimage.cfg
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The manual only lists the notations allowed for offset and size. Document
also the meaning of all the notations accepted by genimage with the local
patches, i.e. which ones are multiples of 1024 and which ones of 1000, and
the percentage, that check-package already allows.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 docs/manual/writing-rules.adoc | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/docs/manual/writing-rules.adoc b/docs/manual/writing-rules.adoc
index e30008e328..ec75aba112 100644
--- a/docs/manual/writing-rules.adoc
+++ b/docs/manual/writing-rules.adoc
@@ -195,9 +195,29 @@ image sdimage.img {
 * Allowed notations for +offset+ and +size+ options are: +G+, +M+, +K+
   (not +k+).  If it's not possible to express a precise byte count
   with notations above then use hexadecimal +0x+ prefix or, as last
-  chance, the byte count.  In comments instead use the IEC units +GiB+,
-  +MiB+, +KiB+ in place of +G+, +M+, +K+, since these are multiples of
-  1024, while +GB+, +MB+, +KB+ are multiples of 1000. For example:
+  chance, the byte count.  A percentage (e.g. +200%+) is allowed too where
+  _genimage_ supports it, i.e. for the +size+ of a filesystem image filled
+  with files.
+  +
+  _genimage_, with the patches that Buildroot applies to it, accepts more
+  notations than the ones allowed in Buildroot. Their meaning follows the
+  same convention as +dd+:
+
+** +K+ (or +k+), +M+, +G+ and the IEC units +KiB+, +MiB+, +GiB+ are multiples
+   of 1024, so +64M+ and +64MiB+ are both 67108864 bytes.
+
+** The SI units +KB+ (or +kB+), +MB+, +GB+ are multiples of 1000, so +64MB+ is
+   64000000 bytes. Such a size is not always a multiple of the 512 bytes
+   sector: for example _genimage_ rejects +1MB+ as the size of a partition
+   in a partition table. _genimage_ up to version 20 without these patches
+   handles +MB+ like +M+ instead.
+
+** +s+ is a multiple of the 512 bytes sector.
+
+** Anything else after the number is an error, for example +1Mi+.
+
+* In comments use the IEC units +GiB+, +MiB+, +KiB+ in place of +G+, +M+, +K+.
+  Don't use +GB+, +MB+, +KB+, since they are multiples of 1000. For example:
   +size = 16M # 16MiB+.
 
 * Every +partition+ of a GPT image (e.g. +partition-table-type = gpt+) must
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
