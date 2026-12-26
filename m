Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4AF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Pv8Hyp4L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OQmQTqG6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A413040659;
	Sat, 26 Dec 2026 21:23:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C0L3mBSfE5l9; Sat, 26 Dec 2026 21:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D884640624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798320223;
	b=CFeQAV/hzM+5mjcSy7RZNDjlSidv+Dz/qZtV3EE1/liEXYBdjgPc6rMhnCAQdGvKUNzv
	 W4UhVk3hf4kAkOrt7HucjJgFPL0px35QXsjb0M1awaXEM+2TP0UAi3+uVVge7CuZzz0h3
	 GiiXKaBEWjqaD5miuaoFf199aUmIWD9ffq+peYnF41Rd6PrtVkOlKP+sRwrPDVMCHem4b
	 7dCZLi/k5W4sUHXprshMigqFv8Wx42FIE4l1Z1yvIXylzGRs1xjH/h5dR6zPH9thYlr+A
	 gl+FLSFJcLNnqW66aPDxVYcVyqzJdVDakPzwvuIOv6BscDr1FuitzAayPeOxp/TcWkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798320223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=IuTXFhPGh+vtpnC4QDezHz+O19fS5fQ8+5xES8P30/iFjBlGGa2ZM05Kc+tEbUKJ/39i
	 d8q7c4cJcStso0H36wmgD4TZJa6Qd5cnYddDzXaPDpWte+gHQVF7pvfK/zXpoPB+LvtjD
	 /pLR2rVO2eLs6nEDJEl8b5Do2jXN3mu9OydMdEQifea1xatQtkkTEK0TKimnZ+cvRxPi7
	 6DTSzTYPMtfd7r3sAk1taMAn5xnjRC8UDzNGJ3kLjFIrbtG+BNODugjnqWt9f79Yuhzmw
	 h2IcOSW/DrtMEajVoGGSSgZl5p/i0zi4McSS97VZ5myjX10EX8Wc/4jzdTL1q5V/R9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798320222;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pv8Hyp4L7pKMUDBbtVTaFmqV2h5HciAlMa3e5xxgb8WYrvZjf+HPEtiJ31q5ZrdTi
	 oRYt6tL6DdQw1ua+NZgrXB6BYv/nKA4MknbNwqdTUblaUwY8RZWGnBF9JMMvjd+6xB
	 CfjUiL9qUQYCDVwoxZhIUV3KlFloxyd9iqv7xAlF4q2Yk4EbvfmRAnJgCcZhu9oxAr
	 Oh3CFDdE2cChYSIoeVBHwhQ2LHnSUYM9qCHDD3HD9Zp1hTrR1th1Gdbrs799Rf8zJW
	 yh904w1sngLfxwwetyZP6nTaqxjlU3Ly4njVh+FPTBwPdCEgoLjCMdJkTBn49mIb10
	 597hkkjMuHj6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D884640624;
	Sat, 26 Dec 2026 21:23:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F68B75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E9F5580C79
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KGOx5RvWKv6m for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0E42B80C8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OQmQTqG6
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E42B80C8B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:39 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hZEmxIUHfbYILhZEnxi9nS; Sat, 26 Dec 2026 22:23:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798320217; bh=vGuX78s/spkbRhH5VKbBHxWiyptkk9PHH4E8o3wisQg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OQmQTqG6/xhSlBtev8dTJVqenZQcOsDgMdwTuVjD0JeBC1iD1CMQEl3PlyHGcsJtV
 /Dd+ar0hvzoob5VKv56wd/ZeLmlGPBJUulXIWac9iA5x0xeMd6jgYO4+MwKbnhLSj2
 scMInrFTANf9B75v10ZhUZGRLX3Mvh2MymOh1aaQzQZAJ0Kxr8qtJfk0Io6G7gcRDW
 QnjECc4kDtw7znwDPWn6vUlOM2mPBnEK+nQ+fkSLuQgVIpmMl7MjaTQFK62K8AIlJO
 MDVLEsWe9vrwsoTo++UHFCItJusUO03Kz9yLowIafrs6xlRhv+38DQELuK5ird2og3
 28bVcpqaQbtng==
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
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 26 Dec 2026 22:23:36 +0100
Message-ID: <20261226212336.3695709-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226182332.679010-3-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD7wmPWd/dYj6iHgoi3CRrkwQ3PBY9yC9BeiCJfO9OpfX6Km9VJHfKaARjz+gOfql6IUmh+TrLhucatVTrFVa9l6o73XK2gerwGR19q4t+kSSgaOVBkj
 QQmouVkk4OKW0YQRM5gUX+znjxCtpS3yMw+LGiUGbkp99GSv3pHif7VXj8HeV+G0iMSXG+cWCGrPib93/SCPRNDSdxO0/+TX4Rh3ue0VQLovzl31d6xAcjp+
 jAn1VC9PxfgEaZTl+tAmGCW+edPYp2Ol9QzaBUNzaAfLOO1HP+YMgX4sUi0XOD34l7WAzx0/ZBQYgPq7jU6C5V/OW1UHz9yWcOL2L+z7QS1wEUcvv0Po+P0q
 TTk0N4WUV2U9neArISnsyI8RVikSJEIQSuJr8/o04iz460oDanKRxcyjDT3tSCpzDXPZmGOWMoy4EMp/1vs5sq5oBkj2mMAiKxRTtOwRfB3GTx4EgtLALWSp
 tfV1qsbUvCEvPUB7yFx1HZ52aN+8bZunuPgiJj/11z2/9MrxEquFkuXDhBiNr1vwIVVul2z6jMb5xVaorLktsvRJeaAIKo0j5aF5dKrhPR0lWrUE0J+IGHJW
 dQYLhyZTOzhijYAVXbXNk0+RqglhMu6Yy0qWMV3w2MInAQxjyWDioqfsFkNf26IkM68mhOCCnwe8TVRsTBDKZ0nA1pCQ1Fhn/OSWbMutWDVfSWvA1cMAEmD6
 ZluA3jQx0Hk=
Subject: Re: [Buildroot] [PATCH v2 03/19] docs/manual: document Wi-Fi
 support in defconfigs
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
