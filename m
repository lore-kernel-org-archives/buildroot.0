Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DB8606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U8BFWKDn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aMD7FlSd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 924BA605E1;
	Sun,  6 Dec 2026 15:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 30z3B2Oy3PWK; Sun,  6 Dec 2026 15:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF357606D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570242;
	b=rrpeZkWW9LUm0f/D8MFt1NytysPh7QS8GPtzkuaZDqRStSNN0KAzH1JweJgxy0+7YbYt
	 eL7k//tL47K1oSBC+XFh+pSy1CW/ETL7xuDTPpFEB2WioFfdx9m+VfRoHhnbmeNdinGC3
	 /56Hwuarvl23iv+NSVl/+bipZg+509Ug8j+igSo1XXWDWmKK9rd1eZ/ebT7sXUiQ9m4XZ
	 2V9SdOBozDCFhwQRGXw2E5KxDVsrp2an7cFt7VWcPINCiI8JVKe9+UGZhjK4m2MSu7jFr
	 b09h7aRp+FBjC52tpiGPJwTNZYwftDqTTa9WNYy7virVa+mLYtfHVGwihMde+1WkN1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570242;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7O8vHvuS3AEwtDa2kWYkD1/u9qdumn9mSllvonsBsR4=;
	b=nKW+sphl8fyD7/yMhDknrT3dAE5+yRE9GN7Pw/CCjzgsw7vvV2SQYay3q0MUUGj2ZdzK
	 zBWaab693cei91yQyW989Kb/M8yTpeju6Ct3dE+qH3clfefrAoCAh779roDjbNWov0pnf
	 Cpk+/DVki2lPqB2EInJISYKeC6hIyO1ZWeLVm/42U8+C6cGwKaYu4SPjqu9mipGdP8Z+N
	 ClpIAT/MJysFcYYKtvQSS3AX/zcq+so7Qu2RYbSRQhTNpBNmImGV2kF8n91RXHiagjLvS
	 ogkdZmMlTRZS/Jxaq3eqgPS419lmGZE0hf8fqQn/DcrRoe8M5LsoNiLwTwExHq65How==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570242;
	bh=7O8vHvuS3AEwtDa2kWYkD1/u9qdumn9mSllvonsBsR4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=U8BFWKDnJs7fXV8vyE15iRx4WLJME58pjgruFRgu1IBxqV+VUsCTb7p9lJkynx/n9
	 er33E/ljhqyzCBM4ALhKnL3nGGXZEafCVgsfcLgw1iLFnzC9uH779Ss8WfB4sqbWAy
	 1w4O99a64hD03udoyWw1hvtmRarEYytq0QOciM1dGa1ft2K4RTgFVI3gd3w6e18BS1
	 wgs9isq8VHggyg8ybmjz9JMe5Asz8dPhdfrqT0nllCtAYuf/KYIntrE2UPvsAGA3QC
	 DL0lkSUp5eztZFI1qnu84v5oCRsfY5phOFawNGxWk8FAdky66nXXtWYFQHBdBm3iPX
	 J8o0MYrW2ZZTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF357606D6;
	Sun,  6 Dec 2026 15:17:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D59222C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C73BD810A3
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mOk-LUjeYKWr for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DCACE8109F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aMD7FlSd
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DCACE8109F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:17 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzFx2uEuW41baDzHx6d8A; Sun, 06 Dec 2026 16:17:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570235; bh=TR2Iw5uOhNPHrgO4vKTkwmjiacv3yoFmqkjENlprPrM=;
 h=From:To:Subject:Date:MIME-Version;
 b=aMD7FlSduoCLWq6YxjlU9II+dmwu3QorZDdajWs5B9fETElwNlJkqQUmWC482/ay+
 deQNLa5ZhJzaijlOSd0XFLTHpUumnjhCCkZ/6Ev2z4O3OsomAY48JvS36F+cQOohoA
 iv2q9JP9MCgzLGaM7/RE9w46Uji6fSqNdogJLg/rHgSemB2rb+JsjQvNLvF2/B0lgt
 ZOH3Qz919vvHqKm1fTysdm1UlZOf987MJ2GvNBXQzapKApf4zEOB96wxXADD43SHAT
 8gP+Ilj300+It2CBmr28sHBmOsxXql0VQtz0mzD/lv6k3ao77h4iP+16QlkDAbfQht
 kXFeKBtFm8bPQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:13 +0100
Message-ID: <20261206151713.3230143-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBoFKzuWO+t6N5gvkk09tvFhoJm02XaVQ1ytdwhLSVmSfnLmqmL9nELrHpL4sBWdjCQuMC6LarrgeAieuwCj/xwZMcB2dJbMF7Uodlr2n86+9pGqtTWZ
 jJHpWrh8r/4xvntUKXKojm+XiIMrz+d8ZEAwxRVRa+fkgne+ByS0jLDyCFU3xRBvIuGLrjdPuQqu6kk60CXXj4TNW/5NukEIN0bccFbFRkeY40fvK1N2sgmj
 404f+rnTs2EYytsIZPY3Ek1OjU5BH7loHgBVsjHOR6U6n3+LTEaNelKftVjGVAbZzt6W7N6zGMxL2tbY1OJd8DYbQW6ZvuIafmDQgZze2QStwubS4jS/Wf+V
 NFZKHUtvR3Cobyg8poD/k43R/ArsdjRbEhEWZKcVMPyfQ6fWpAdTtij8HWZ2+haMkX+aTCFi10RdgiinvFLgFKI73WaQKCzi6tGgDrk+iX2CNh5LywABrdTk
 B/O783G1JbFSOAbTawvycxsAEWgeR3xjWNqrgYGiJwmEzMm2KNOxyiYjUaUhl8pIh4qfeaOYZ2FD7znL9A1uSOHI26Cu5Tg0gifvz9A1XzeVQsdUiDNgztRu
 FX4YE3t2LKDCkr9qqZQth0Tc8Guk4kEsDm2i09kfg4/T/AO4yZF+krPTuPuIHqb53rGThrm3TJS5fWnwJhyXuZ5hlL8al0vUmDXDPtvbeTPuIPkbaS4Upsql
 33YPWkk6UniCWr6wmPKFpH0/chS3kXP5vvezXx0SOJcZo6Et941sjN9wsZdxFT57Wj7QokH7FUsv/3sAUlzXhAXAgS3lGEqMX6TEkSCm52ZCOgfFugrXS/s7
 qfDpHmR5asvrHt72BYs+3U4yltUpajhOPjZr4Go8eSqNmDRYD3l6B/97v90pDMPWDVfTGVK4olHV06mjRxetni/W22xh9XtwHBgTAKLUzlm/fXPdH1uq2GAX
 NmZLJ6yzHYLSRUOC1s8A56ParBAsEpyVuOhG0NFa736AYahcNjPJP6DOuJSU/ZT3X8grkE5XlrJqisCVcaAC8VS3XIz6sGdw+M2xaVqqOwZ3MZsWX+hS/BzN
 ltmnzCHwsZmAby14RCZnFFb+Tr4sglPwg8ngQZYoNtzejFlkzms0L4S/xydqNsSdgAHW5xddbOrcSFprheF5E7sA4xMBZIheCJwQNgqyoHNiFkbrnpB5zo/9
Subject: [Buildroot] [PATCH 35/45] board/polyhex/debix-model-a: set
 partition-type-uuid in genimage.cfg.in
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

check-package doesn't check this file, since it contains placeholders, but
the same rules apply:

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to linux, which is what
genimage uses by default.

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/polyhex/debix-model-a/genimage.cfg.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/polyhex/debix-model-a/genimage.cfg.in b/board/polyhex/debix-model-a/genimage.cfg.in
index 10c52548cd..d76d154006 100644
--- a/board/polyhex/debix-model-a/genimage.cfg.in
+++ b/board/polyhex/debix-model-a/genimage.cfg.in
@@ -12,6 +12,7 @@ image sdcard.img {
 	partition rootfs {
 		offset = 8M
 		image = "rootfs.ext4"
+		partition-type-uuid = linux
 		partition-uuid = %PARTUUID%
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
