Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7637F606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MRgk0rwi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oIo/gHTA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DB89810A4;
	Sun,  6 Dec 2026 15:17:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cUGz2IAuFuZz; Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7307981096
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570236;
	b=eseW00eEN0owV9/Ua6LnnojVx0fVe6mvski9R6qqR46BTvXBzaxGh41Uh5b1o9ohDgCy
	 hinHfof6xlT5ESjwLDDqJ+Sx9BTIrPU9UzFBnf/XvxuzejMQqx3d8JvOLNVWiFoxETMe0
	 1iitT8x5IObkXdgWMBTsvmdAr0qDSI8EWio8rqJFrz1PBpeTIgDFLOrmbrNpLbv3np/2O
	 +RgaA/aImWn6JPfSCmcfU9ec6W2z3c/KYZU8jxLopThdDOSQtphjYW3kunK8kuySFxTzv
	 QUHACUJerqssUe3Q7RTgNsByBbZ6YulRvWVdbqZ/j5hQ5v2FRG1jLZiL1fOLSlWyb4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0yP5D4JCZXICdLjUM7N7XhwAf6VcHfO52tJd9FsewNg=;
	b=YM4AKxnJpkN/7DogtFoqhVbeYWxH3PucZ1l8Oyiz9dJKu3OT7V5vroyRHDzrMtFbI3GT
	 5ISkYoxVKTQ25sq0YAz3iqRbYXmvsNEPK2RQejY1GdcoxuJFsqZspRGZSgWhIDWsBK6SE
	 kUHeXN/xu89va7ejdLB3xez2UxeojHXWzy+HLxmzaze5eQL2DZ7vvQOZvwIIK7qmrKMwP
	 312/73S1UkYpTY2x1OQgB3Y5b6zMkG+MxTxbR+vRsirZUpRATkJwb7y4tZ4x9YGYlEyLM
	 qirVgjURtqn7iGAogXkWv43knr3TqrznCjhQDRbX2ILTm49P8p10Ue20AwaZevXtnKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570236;
	bh=0yP5D4JCZXICdLjUM7N7XhwAf6VcHfO52tJd9FsewNg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=MRgk0rwi7J19ramcBARMxaWrKLhKlLlS3sA2BX+jrM3+GGppwGhBXAtCuWbgCoW4+
	 2cA9V8jG2m0/kzrOtJV37ENEo+hm5axgsS0K28CoaX8k/tCZ93tRN7r4GWa+yFrYpa
	 uYWuq9UJy0mWmPQloNsPMOTWyAD7kCVlAyiWS+j4+JTjuOT5JSc9eCHrOj2s0I2Moy
	 PGl4Bda3wq1cDbQVVwpege9Bd4DPARGhQwRlxgwQyGUZkTFc1MF82Smfdb4tBjnCGF
	 oHS3cnuQofzZmmp4Alet6nBbmySRu8odDppHjneKEyBR2I3l5TdBCLrVm+MjgZs+NH
	 l8HaCzQf1xl8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7307981096;
	Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 220362C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 07D6460673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xX88KipK9Be2 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 258C8605E1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=oIo/gHTA
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 258C8605E1
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzFx2uEuW41baDzFx6d5v; Sun, 06 Dec 2026 16:17:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570233; bh=75oaO4oQ8fH8aEYrvIOTeLTx+WbYY7pK5qKdfBvt+1M=;
 h=From:To:Subject:Date:MIME-Version;
 b=oIo/gHTAcoOVdAovBaFuZcCjgBPmMCGQqbZYhO+qbxea2X8jyhyU2QdFudvPRtPhV
 6uAjbkTlIS1ptXgnbpB/v3T84CCTQwyKB2Pl0afugf0N6jQuHnC+lWrQ92sG7iY4lU
 zZZS7zHBEl9R/nFaODbMY36eHgQbiH46jnaK2yW0Ic1CNwwdSnOZYuCj5kovwH0PeH
 7NNwhplXASHvdTcLI2YUcs3vaGz+oHVYKi6aAqJbhhStNS0SarzyYwoFuB875D6IFh
 ftLvrE4rUyYx5fF4KQXeLPariybNwG5cd6pgr7Dpg1uAlj/bQ8oqGIRSTsY59r69v+
 SLV870H17MfDA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:09 +0100
Message-ID: <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDob/4nUyeoj+JhMf4Op58/EGprAhRpfcZePEGnMxAz0jjbI+QfXQ25A5ELdr83SK3xYG0IPAt/lviYWjUNFFomVLmDd+xe+Ha5ENoOXW9G8iCfqyeC8
 HmjASuwcNn6aK9BZuOI3Ov8uqXxG+6xxH+CSZRTEEjpwwtE5wKs5qNTjj8h3VibBNs4Xwptf/ccFi5cLptewC3YDlLrz//l3Y9PMYFJ0OaBYVGT489WuUYYb
 WMgM4GSidfLgYkx3MFthSNZPE/pkZkJO5B4hKxwMIjDJz2ulCO2lwA6UyqlO3CMHgj6SXjo2WZcEN5IpI333QlVbRchdPxNuFd5kumL2Yt3X3GFqp8S6QVlu
 +OlFN+XVtEqywAmjzDAAP345qIZsxP8OSuT6ltMaOyVDcZxitcZM2vkAhXpexx2AZdy0Sl8m7GbbPwzednusWKQfwsIirIvyAAruUrC2FtVkB24HX7Ybiw+K
 6SIS9RPN+E3gbIhwt7w9FOCGo3pVdRKiaEE9J+PvVZOis/6I7Oy6w7qJ9ANsNuNUV2WzMhk0Q5CaMYkbs8ki5B9eXdI68FSihEbpJ8QwmMNh6qtRRubZaGKR
 9wjgqP/XJUNIjaF5zOPedU5jmRj1prVNZ07f9/vDcCoVJJXMJxEeGTWPCdERzAIq1DkfIjCKV3QV4xcMc9ToGFglAxAJXgTT2qDXNaso5tjuuD0kKuxZ4tKd
 lRFA8C1Y6Ffq5v53T753SOx+1799gfP4JJepA2CIq5ahO/KZKYbfFhCGL77Ng3Kd/PIocLrIKPAqRIO/0/lh9EEr0YNeimQBIH3XnNTvy8yEAlOLWWvaekbq
 Tnf0biCDAJqQDMFSZG2e6zkV63OlvjFLdd97WtQIhZpUViIFXS1udVZjwCzkbxzw+I4gsVNg4tlLaNDKC3zF8xon+PRBIl6TiwX2Z+eU5L2fHtrB3GkawJvD
 CPvkIQPRdkwGg3fkOPoq62c5CdD4VMy20bIHtojeEGX9ngvcasDsEHJfSuM4yyU1NUhtfVODpzFfW/pX9AQQChxF8OdnNq42YNtUFSjF7HbM/tvT2mwi0H+H
 2/AJEzI8EI2i9JcW0OBvppGvmRsiEtt+abZJrPIxsuITLlG40xPgWvBZy04wyYj3HP5LGeAo4tW+dHlCoOR8urbn3HoIHTVMGfSIFhbOW/08vSgvGrj34t7h
Subject: [Buildroot] [PATCH 31/45] board/olimex/a33_olinuxino: use IEC units
 in genimage.cfg comments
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

K, M and G are multiples of 1024 in genimage, while MB and KB usually are
multiples of 1000. Use the IEC units in comments to avoid confusion.

Only comments are modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/olimex/a33_olinuxino/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/olimex/a33_olinuxino/genimage.cfg b/board/olimex/a33_olinuxino/genimage.cfg
index b48e12a831..f5bbd40950 100644
--- a/board/olimex/a33_olinuxino/genimage.cfg
+++ b/board/olimex/a33_olinuxino/genimage.cfg
@@ -6,7 +6,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1016K # 1MB - 8KB
+		size = 1016K # 1MiB - 8KiB
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
