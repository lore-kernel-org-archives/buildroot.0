Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCCA606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SBknsc4W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ExwktgQi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7A2480FBA;
	Sun,  6 Dec 2026 15:12:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WBbqVH5Edaxx; Sun,  6 Dec 2026 15:12:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D26DF80FDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569931;
	b=alyPwMoJ0WkohJNQ19dQgPBWWIjoqCcWyXDpuJ7oN+JfZPQZLWM8YT2ZhfqXjIxgA/L5
	 iFpjwkgKCpHlAKtSDY9LArNlT5DpOUHHu9TjTOtJZ6S8BFOp1UOCqQ7/p5kaxj6hAmNTm
	 7y0xgRGjQcfhUZ96jc1nQK2P00dJxw1z80NXhUJYdpkRv8rVjZBNhf6BRC7NdwvKyU/ed
	 e1+g5EaV+BssuUggHtmSMlHkakLhE41V/SmWZQmlMUD1+HuaNRY14SMC901Ww1zIg+7zu
	 rBHj27xkswSRF/eFdzIXha8ypD2MepGhl6u8ECqgysLAsIPD9bFVbXnKhpj+8DpwHag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=31PdXt5UAxt7LN6Q3CGclZony56vop9AC5WrWd+KDWw=;
	b=mo2kUkuy85WI821iSkuwCCDWPE8OmMW/d/XAkA4WiA1uULH3mAlgRPbt3rE/9FI40/yA
	 rBEQ4xvvpcIxYuR9pp22MI4zKiSmCSqetgcW6FKJSCIJ+8boXI+CBRBsJh9WNlGExgPbf
	 g3vD1WMtqrmMXwuqxkVpnG4hcvNTh7mFnuvuHyTvW03S7eLmBVs1NGLBgKDFutR1QXVH+
	 E9z61oeHD9vohYoboWJzshev4lrhsT1uFGNGmKRz89aN/Lt7zWAa2abtxfOdZ6AiLFZA9
	 DM6eR737D92JkRW5IPxi2KwJaBZaovY9sbNoRwoDCsmm7olK0N7vhm+u9KyooriWKgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569930;
	bh=31PdXt5UAxt7LN6Q3CGclZony56vop9AC5WrWd+KDWw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=SBknsc4WIb9HQEgSrKZpNetBGhtp2f4sS4ThwohmRsbrrxXDrYwZSRAyRdgFjjPMQ
	 JUs4pySn/DOS06qjQexkx0Ucx7II2Cf8d0g2ZcnqfU4qHaEzC8stolSYwpmk4UCis7
	 WelPp594GVbCkExip1gfkWPOZIKT/fKuCsQcn7j2kYL3BrYCP5g3x0ELlB3N1Hixlk
	 L2HfKktFjdsa4n849okziDYzx78aMjW9J/oPtQsdpJgKEmov4ayIPpe2BUR2T804iz
	 7F71YrlGLQT4NBt1R/9s4N/Srfr+dlspp3WcCjfiZJ3WBR0JIpAwEr+8gJIRLq/Fn0
	 mn5XOUuhm5q1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D26DF80FDD;
	Sun,  6 Dec 2026 15:12:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E1F036A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E5293406B0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J97_N3RO4WXL for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4F1740595
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ExwktgQi
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A4F1740595
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuJx2r52W41baDuJx6bkK; Sun, 06 Dec 2026 16:12:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569928; bh=CXhFAxQH/6w8Enub93uHcFTafzKgJvXZ80al8XvsNZ0=;
 h=From:To:Subject:Date:MIME-Version;
 b=ExwktgQiqS+CfQB4CtjgcRD/2AlosH/3W8QOI8Ln+zeKq+dqPLY9rMR/Y0yFh1sWF
 Je/8GFmXVTCcjLn111JvcpR82SfihKpUNQJHuUIQdw6h9UCeC+Mn2aKJYLatsNvpbZ
 3pJjBoclPpJggpfqyF3fhJBVxaFVQMAlw+IDfb+2d03kAbmldxJB15iroNc8MTD75s
 xYB8nBCViu05FvpciAOyGiuztfGfpsrYw3pRCfXZkA/rZA+Itg0zWVdHb0B+UYfOiv
 zmqCK05c/HPsGrZz6JrzX0aYgUuWgmjWofFfW0lf/usd/Vd7r6J18CL5ZRsGIznrUI
 25E/UR/2ZjS3A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:07 +0100
Message-ID: <20261206151207.2924888-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNuw/xCHXHWA4RrUYQwttSBqh0L9/Im78cF7fzlgjrEd0naX/w7cfDWpfoPNPJSpOf9/xEZXH3GB6069Z+I0FzFC2Z3ANj7zWdU4xunYW4L6NsghLbQ6
 kGfCuonl21rCJydK+tdObQxq35YMOuEmXkJXdxktrhoSnr4q70EhHD0qld/R2MN66IB3/+v0Sqwf9SgBN04O8Ub6oRtk4/ePxBY1zgtJ6Lho8BjBbNTGYIWI
 9SgE17/fqbyWRbMwg1htB7j3DS2NacXz1H9rBN0h0dJSMMFwi+trtxIChe5V+CXWLkbdottYfGUU2b+1Q0Ihd1z5PsNrpGxgs9gi0XFq5W7vprMnzCzzl9Vc
 cG3r+62GzcAPz7hplOIyL8azCh3cNXNmWLqMmgxAujjT9rv01+SQnAeecsBP/tw2tvMeNxAO9r0QbKSYPkyQE4Rd7zP78WsQSzlRfJGcHElPkxEZm4KMjShK
 nDgTxLkFPZUtRLc4evNLx5uXj4mm0U/gAv/zv07kx+tziV7vcX5ZembRddtfRR01DrUmli11oaw+rxSivpeEsD1OADLpgvrDj3r6sWwIznVKMLvGFpJ/0jzj
 t87rX7iMuoOcvV7/BJWD+r2319LFOm4oQN9NYc3uOZakxFFGfdnj3Sr39YZ1/g443n5mIvKWtSfTauIp0a4bTU8jiouE3/kICtDtCxYdhr/4ZcyE3KsFjlrw
 vheI/f4yiABQSiaxx5T3m282u8p8elgF1MnX2Hf3vT46e5OYoeIJ1UOtXIqg8tWUkscoRbI4CvTqfg8/dW5LXyWNClO5NlUsfQuGcVzjZSyU3FhIhaOR9c0M
 W2+cXZwV7kjOh3g60F3xf0JshxTvN0ozPvrxS0GSOOt8tfvdVAyImcLd6MzTA3jeUak5d1Pdyx5usG59/Vt+JbTBn6aHoUVtDEHCEiD7zdRhF5RN31vJe7Jt
 gjPhX7R31D8O+9BzHJAQ1SQGD9XEcVDV4zUqK+Ihh+xpeJAm99QLBYWcg1QTVSeXLQliwUcCAczwg1G90E45Y+gr6OQv3/LLLQErL3cmJgKghl0erdFGUUmj
 8jNZf2dEhQX7jhaldNJfQRfTfVQHiKIURP/JDt694b6J1LehyCOMKi6+R/IU48x/tuhAeZFeIzQLfEVwBq7ZS8cFT4YCraItxUG8lmekEt38YRLsR7bkZHVV
Subject: [Buildroot] [PATCH 10/45] board/bananapi/bananapi-m2-zero: use IEC
 units in genimage.cfg comments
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
 board/bananapi/bananapi-m2-zero/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/bananapi/bananapi-m2-zero/genimage.cfg b/board/bananapi/bananapi-m2-zero/genimage.cfg
index 1f565b5238..aa3e1a55e7 100644
--- a/board/bananapi/bananapi-m2-zero/genimage.cfg
+++ b/board/bananapi/bananapi-m2-zero/genimage.cfg
@@ -18,7 +18,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1016K # 1MB - 8KB
+		size = 1016K # 1MiB - 8KiB
 	}
 
 	partition boot {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
