Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2280F606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dPesu1XV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QYSERoSR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC4F48102A;
	Sun,  6 Dec 2026 15:11:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNpr7jtQ27q2; Sun,  6 Dec 2026 15:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2E1A180F9E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569868;
	b=Gy985kvdKZmdRrYkj8ssJVgPz1vv1BLs2jcSu6hfRP1eyJtyGeEPQPBSErjae9jnCUjv
	 be3txo7czNFJrOPcSYKVwNSZaiLTq0hZH4aNTZNX2b259r0f3D4DePX6BiU3hEG1SL2vf
	 mESQ94Y6rJ4ZBxinwWCgQ1e9XYWYDXRewKVTbRa7fIA1+tacVEqHLR4PzRJd3Ft4qLvlB
	 g0nJzEsEMIK+UeDbZ/ou8RGDN4nf3GU+vpRn+OwJc6SjMy8Vi2apfRn9GWpvD75pXV1ja
	 UqrqW+ANbrqUOpk2drVJSOHJCI5U1jomILSBFvLhiTENF5CuOnVOMowu9Zw5ez5PLqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=3fcV2QdTwJVmSvk5ocdDPapMFFIJaqMd3h+mq3/vNNA=;
	b=qTW4hFLU39tD+XxQR4uXMHgX7JeKrlgj8VGcLQdFQhxgypp1MX2Z2iuLRANzfP9IpPAf
	 yfY21j7aUqBW7Ig+c+j3INf8DuH2zZNuVpHT1fK9pZ6KUaYIYLaRCRspNY0dlJypXPGj8
	 nSEvtCm8laQ4ulPG42vcRFAVDWs1KGheKa1Ofpz1nS11qVRrf1aNns21C+5nUXB2juq0k
	 /zqEza+TtciSDInE7HyMhgLrqIHfWxk6KuxejKJBJKUi7+owHAVuOafj7Fsp/TSshqKOX
	 nkLH9wkPMwpczChwKA2h8ejAdbE2ClGahYQs42Us/9QbL6Tl2MFwHhkfokgk18Cq+zQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569868;
	bh=3fcV2QdTwJVmSvk5ocdDPapMFFIJaqMd3h+mq3/vNNA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dPesu1XVV87E3vsBvyZD3lDzf+DrqwnY96hUxWir8ufDGvEotih3fPas+yQCjM8Yp
	 7gbdNZwVlcQeoUUVYd+dEOPMm9NIT7/wLZ+sIrHZLZ9S9H56LBQMnnGWuyzkE4kdAw
	 RTMj/0XMtl/Y0qzmU6wUjYFus+j9UYkCc3zSUEoRV5/l5GzcRPI/B3MoFO7AsBNr6W
	 ftqKdZ1RzlKRUuA2iTAvR+tJw/F6uHO4dd2SkX3iBXm2bHmFyBQZrfuiI0Xe2O90ix
	 W4qd8whjfDneHs3BEW0vwxbC/2FJ5PhXSMbmbOsaJx+kZ+MR0JFv0sO2uxzwRQTHom
	 0UgS10VZ5+/pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E1A180F9E;
	Sun,  6 Dec 2026 15:11:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A48BA36A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 96A43406B0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M9e5gZ8vSmaB for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:11:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8605740595
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QYSERoSR
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8605740595
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:04 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDtGx2qPLW41baDtGx6bSJ; Sun, 06 Dec 2026 16:11:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569862; bh=5Gyz2BlFKQX5jD6kWL0gnzHxvvLXqUEhTmGbBsSJ17o=;
 h=From:To:Subject:Date:MIME-Version;
 b=QYSERoSRVk61Bs1HAjGkzEM/ytanTCAb+JIcy9I/Omj/lAAhfkixg240hjjMJedhP
 pl21Jbcqlz1HI16rHDA5lPWMe7v6HwnR6z5fjR4hUMMMAfudBi+VtTiod5u3MEqIG1
 V6wIVZr96CARdcVyCXSdli18NU2N4sfsBLD9m99LsfJteEj8VkbbE5G1U+xaaqETB3
 Vbr8jJF/oqxNS6eQ6XYJBI3/JAB4Ttn/2kMvOGgk58HTNPLk4wPDOdvyBfKU5her+h
 b/ktrnLsHCKPd6aluh261ezD4Uv/1fSwEuARhwHRFELkskAdTMWLp2Er2WCMIeVY4n
 cNQXcevxsq5dA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:11:02 +0100
Message-ID: <20261206151102.2867647-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAdXlTgE650UrTd/OUdWhTjHrHk5GJpON0qVoPsUy9YaTc5IR/qjmhUa3Cj0wqNBHpONCaT1W/7EQN8TwAUjMjbTywEo1+lZ3GhpEpMbBZS3X+m8nJSu
 w2C3UPUSM1CbgzWr3ol9SXHlaomhRJjRQyp52Ssd6fhTOypo8wngwLNR1dWCyVEgtA1x7v9QufdoNonEK++0+T5G2P3j9dgts+gKLqLibSAhdGTT1WaNe7Zw
 7A7204xqqzDhiuYBxoxW1ySfTmBCZoExFU7/0VLfbbiMCXOyORm2C/xQPhnezrAIE5Z3wNENQjot8we7WOvE2QwqK8GUu/FRl6k8ODuM7+adJYenjhWXpOkd
 1Mv+v9xWKLbU6NQ2UaJc1bLvrPtkzZe+ehS5rRs9u1vyw7EJ9nVzyLHJ2aC+0z1hAd6SmJtsN/HL2sMLwTPad/T9SwW46yYVbMtSW21IImOUved+6OEDCye1
 L90juHUZvH0IQCxu5E+kCeHQyB8xPWZ8FOmdjxquS8Cz5N/yVjZ1P1utytp5NyhqcTxcg+fHsV8KTXk32or+tj4+Q02i86SoZS/G+v+H5nfRsDKxYNWfB7GK
 NB7kfShmZtepJdi/Bn1BgQb31t3WlNnS+gkTxIjsBD6t9mWWR+avJcdg6zDdYnPgIqMptccEnWAZ48p/MFXazQgos54ZtQhbaduFabC3ADoA9mVmo2Z9NLJd
 LewZBmzjAuGQS9fNE267ig+KNqsoXPsAzLknLl/iVspuu9CY/7639g6gYDRbqx2/03TN74vfnDhqeRIasOQrJR9Z/NGEMKSZzr7XEQOD1PgKB2Ml23HXPh9g
 V6FL4Jab/O5pVc2RIvO3ebYJnaTu/zWIfl33zMvEnu+9xWKFg97iSo1ks9/SCFYMslu95Iv+mBsBYCLn46M+TDVapDPgF2gw4XTkePOKvRkTjEvLa94wSv3C
 WVxBv7gWMKlUtOCGb8IWqBsRsDuBhILpQTflXCrwgg4ts4/PHfvfTrHvrUtZ+WvxcFlctqoiO1Q33KmwOmPWVopq0kM6sIENHvZiIsxseKyEuPQzYJzD7K6z
 Q7txta3m51ZCju5hWqqHWiuPYzz0gUGvkIiIvkj4aKajXO/FQJN4q/kM6BLA0XNSCR1X8cM2ZBaI3HoC4IsY15spC3AYoWbWG6O/poNFlpNj478JSe4PLXr+
Subject: [Buildroot] [PATCH 04/45] board/orangepi/common: use IEC units in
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
 board/orangepi/common/genimage.cfg | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/orangepi/common/genimage.cfg b/board/orangepi/common/genimage.cfg
index ad59d1970a..388fcef9b3 100644
--- a/board/orangepi/common/genimage.cfg
+++ b/board/orangepi/common/genimage.cfg
@@ -3,12 +3,12 @@ image sdcard.img {
 		in-partition-table = false
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1000K # 1MB - 8KB(offset) - 16KB(GPT)
+		size = 1000K # 1MiB - 8KiB(offset) - 16KiB(GPT)
 	}
 
 	hdimage {
 		partition-table-type = "gpt"
-		gpt-location = 1008K # 1MB - 16KB(GPT)
+		gpt-location = 1008K # 1MiB - 16KiB(GPT)
 		gpt-no-backup = true
 	}
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
