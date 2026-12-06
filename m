Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA65606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i3e5mlRG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YtIjvHRl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 098AC606A2;
	Sun,  6 Dec 2026 15:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dMkJFELHM_mp; Sun,  6 Dec 2026 15:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C5296067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570365;
	b=khp5NYjYqwtbizeq/l9TAPiIKJvpN6PEQ/UzY56pQk0c4uM5s7Uz/RWNvng1sIKSh8UA
	 0TCGu91yi5thr4BDcojJ2YkcnhApCTeEOkjpgya22kQvKE7YNoRsVYlfzGz9tw2Lfo15T
	 GtHvTFa5JxUGCPtLafnSG3XuefRJPopVz2mx7GULiCw+xqb7OhLSd12k19hcuoxnTlmKw
	 4VNmhHaqIu3KHBrIx6qSUXxlP+BTedqj3S2lc5r0FWk5zJ8J+1gJJiI28GcIUdKU4vSlx
	 XsJ7rglv7+WcC/oTVwwXQI2ZMFKNDIP4hJR/bl+sYK00yQoOY0N3VVW5vbXd8qkKBtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xxgIOAv3PgWpO4efT4XVaTBUvgZdQQkp/VpFhKDf+hA=;
	b=Ij8hc+3He9DsesXkNN6bOmVOJvjV8XFN/dH3LIZKjBbynMW3bQ9S3Etp2NZZK+1Hlcbx
	 2Qs9V2Q2o/zOJZwsbSZCyQKbn2Kp3tFM9p+ehwpQoglr7jAp4LnGAqq8aUZ/6CggH1wXS
	 j1MzjhPN9JmQW4TB7swsYXjl/eJOAYZN5kii+7O25xtIpQn7+xZFj9MgiY8nIo2Q+HWrO
	 esi2LAQUxkOBr36/iIjC6MqRMUTTuHYEJeKbEcAVJoa1pXKdoLptae3p6ekYemDVK8uSi
	 pNcnAlkDgKMmi1b5DHbu2vRfvD/svV3nqU+kH6uAfWmL328+q6twhKzWl/mjZjtcppA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570365;
	bh=xxgIOAv3PgWpO4efT4XVaTBUvgZdQQkp/VpFhKDf+hA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=i3e5mlRGUoa9pkVwK/ZWAeZbB5jdEbycCFQPazczLrTbY6jTG9EQtuB2UNkOEa13h
	 dcV4qV28M3Yf9EKKwkINHo9Q+iQqe7Hbn1CGhFTj5AYsbLrHJEcW72k95eO/wCjBJb
	 HdX5pObE0crna5cJCvSUxTvT2Xt+IqFoOwGyrSjDJLB7Y3oh8rimSQbBxwzknUtGEj
	 ZrIHR5bdk8tLrz0sG0HkMC0/hi0L8asqOnJ/PBUdci4E594lIxQfqNlpZ51cLcS5HZ
	 4J9AVa31WaSxXekqbKmIbw3c/JWt/IuqUoggclu5vLt0vxyHL7TbZP/i2q2898UeDN
	 pl/lj+9ET8NRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C5296067E;
	Sun,  6 Dec 2026 15:19:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E82AF2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA0EF80F9E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CqtNLZ2448kk for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D846E80F8D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YtIjvHRl
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D846E80F8D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:21 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE1HxucdqmE5TaE1Jxh99T; Sun, 06 Dec 2026 16:19:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570361; bh=QGW5cpI+iqmyoOYf0IpmVsaHrQZx2LF7aKAsa2oX5W8=;
 h=From:To:Subject:Date:MIME-Version;
 b=YtIjvHRlG7+p3jRqZ4Az6UlWmQKJD5DvBL8FIYWfj2++zxnO4MeicSLqN+KDdxWw/
 8NJmpWHcMsy5g119UPcvvEktsUfra5T7kIYqihJAPvB5YlB7j020tWwka3I5cekh9i
 65mhv9pqAWKUrDLelytt1e/WTyp5NaCP8U923Od/vpQsFL2sDis4wD9M4VoQpTtd1F
 afXl471ISvapq2FS7GRiDP5/V5/tjDmAsRqddOBmeGLXIB4fv8gTi8EU+jYqv0ldVZ
 nyzwq2FRVZnrTTp+Bhuq6EmKWYE0rkwzFzk06EZjdN4pf8jD9m/y2hz2LBLh2aCM+e
 ZnigR7p/lux1g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:19:18 +0100
Message-ID: <20261206151919.3238254-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP4iDUZb2QIn46MHSKjBK7e6GxHCdAih+DSrpziLE2U3PQ75XIggi5Dt0B6cOnNE+qI/DJ23LL2AK16TciX+3qlBFtnCUZ+jRtIsNikqqY2CzWrJWHT7
 BhTQWHKtdChp6bZfFA4fLNeOpitAixyRDbWbUKWvSpg/sm401Oo7SNYvAVWxL4TkWK5mxij+Jef6X1tuOUrh3viBigE5FjBz1W6gQjp16Vngssw/GZMzo+9K
 o7hEqfxBtJiM8rhRvKJZoV/u8lmUNCBKTn9ca4nmtfaftzY6fb8RXDc6c6OfGt3xtk3PcsyAs1714ls5nLiUYyvU+SwxGLlXQEEW22kJTXg54U2Mv6hXZBVz
 NjAA4obyhu9e1zam3mlbsILjP5uYPl3GafeRO4m9nidFK/22f9KeOU5eKr/Z8Au/2Yun50TOpjoqJ04jV+02DP5vNlWusZA+M1X2d5e3RzU43mFmHrKbAr3G
 iv7KD8nlQ7tOkUeT4y8Rz5bAbE/e5M0TvcoZouqNo3niL2cmx1o+rMBhKfFCsUJaA++SpkxdeYeuU1WfdmjXYUDjUQ+gEPalukRPfE0mEExC3G3OfWGYOZEg
 YqE1A67hbW25Cf/sP3ZWC/PTxzd4Y5vf4EZgJRTaW9FxiRh44PHYuxa01FBqj1gclQbbTHq6H8RRRHVUYL5UrK3wA88C8gRXAkFqlLekx0eiMOU74zAA4opV
 kxsN9AHUdBakS3weHrxH8s44s82azM4FETlAqKf0hQBwSpsxYXXKNY0SQdvcwKiI3css3n+9EA83EsJPd6V3oU3aN2lifrqalr06ZSY0oqp0pvcpVvXx5Txg
 AGxUNSTyoMNsNjRYa3l7K9uJDUICxDKVZdE4AKlA33tbb/LijoOXy6PW1SUfhYzkg4Pa0fraQR94Caaj6gJsoZStnhyvvWP2iITI9vFImBvgFtDd+LTULYHv
 txgp1BOpMbEDZAwzIXS1mjsLAzsjy4ZZjCdc6Se61ppspW5xhrtDBv8Bv0q1ofbnr2XbPluc+Iw9DHIC6Tk+FxA19rnsrfKI+O81rYGx2sdy9uW9Q142zCjE
 I3OWVvcOanmG32fz7sjYWRMTnOdkvP9W+ItOSOoyc+EQWB+nP294chfqcZ9r0ReSwwKiOFDJJwOc2mldi9iAFLC4mFtJKnZrSBLH27bnmrPoAKPHhTUvPY6k
 tbbuxzoGdlgAyG64dELicQ==
Subject: [Buildroot] [PATCH 44/45] utils/check-package: also check the
 genimage.cfg templates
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
 Julien Olivain <ju.o@free.fr>, Damien Le Moal <dlemoal@kernel.org>,
 Ludwig Kormann <ludwig.kormann@ict42.de>,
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

genimage.cfg.in and genimage.cfg.template* files were not checked, since
they contain placeholders. However, several files named genimage.cfg are
templates too, e.g. board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg uses
%PARTUUID%, and they are checked without any issue, since the
placeholders don't prevent the checks: they are only in values, or on
lines of their own.

Now that all the templates in the tree follow the rules, check them too,
so that they don't regress. Add some test cases with placeholders.

Suggested-by: Julien Olivain <ju.o@free.fr>
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 utils/check-package                        |  5 ++--
 utils/checkpackagelib/test_lib_genimage.py | 28 ++++++++++++++++++++++
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/utils/check-package b/utils/check-package
index f567e735c5..9f742182b3 100755
--- a/utils/check-package
+++ b/utils/check-package
@@ -161,8 +161,9 @@ SYSV_INIT_SCRIPT_FILENAME = re.compile(r"/S\d\d[^/]+$")
 BR_DEFCONFIG_FILENAME = re.compile(r"^(.+/)?configs/[^/]+_defconfig$")
 
 # Match any name containing genimage, so that the ones with a wrong prefix are
-# reported.
-GENIMAGE_CFG_FILENAME = re.compile(r"genimage[^/]*\.cfg$")
+# reported. The templates (genimage.cfg.in, genimage.cfg.template*) are
+# checked too, since their placeholders don't prevent it.
+GENIMAGE_CFG_FILENAME = re.compile(r"genimage[^/]*\.cfg(\.in|\.template[^/]*)?$")
 
 
 def get_lib_from_filename(fname):
diff --git a/utils/checkpackagelib/test_lib_genimage.py b/utils/checkpackagelib/test_lib_genimage.py
index c6c14b75f5..504cac70aa 100644
--- a/utils/checkpackagelib/test_lib_genimage.py
+++ b/utils/checkpackagelib/test_lib_genimage.py
@@ -221,6 +221,14 @@ Filename = [
      'genimage/a.cfg',
      '',
      [['genimage/a.cfg:0: filename must begin with genimage (url#writing-genimage-cfg)']]),
+    ('genimage.cfg.in',
+     'board/x/genimage.cfg.in',
+     '',
+     []),
+    ('genimage.cfg.template',
+     'board/x/genimage.cfg.template_spl',
+     '',
+     []),
     ]
 
 
@@ -406,6 +414,14 @@ Indent = [
      '}\n'
      '}\n',
      []),
+    ('placeholder',
+     'any',
+     'image %IMAGE% {\n'
+     '\tfiles = {\n'
+     '\t\t#BOOT_FILES#\n'
+     '\t}\n'
+     '}\n',
+     []),
     ]
 
 
@@ -493,6 +509,10 @@ PartitionTypeUuidCase = [
      [['any:1: partition-type-uuid must be in lower-case (url#writing-genimage-cfg)',
        'partition-type-uuid = 2E54B353-1271-4842-806F-E436D6AF6985\n',
        '2e54b353-1271-4842-806f-e436d6af6985']]),
+    ('placeholder',
+     'any',
+     'partition-type-uuid = %PARTITION_TYPE%\n',
+     []),
     ]
 
 
@@ -566,6 +586,10 @@ PartitionTypeUuidShortcut = [
      'partition-type-uuid = b921b045-1df0-41c3-af44-4c6f280d3fae\n',
      [['any:1: use the root-arm64 shortcut for partition-type-uuid (url#writing-genimage-cfg)',
        'partition-type-uuid = b921b045-1df0-41c3-af44-4c6f280d3fae\n']]),
+    ('placeholder',
+     'any',
+     'partition-type-uuid = %PARTITION_TYPE%\n',
+     []),
     ]
 
 
@@ -634,6 +658,10 @@ SizeNotation = [
      'offset = 0x100000\n',
      [['any:1: use 1M instead of 0x100000 (url#writing-genimage-cfg)',
        'offset = 0x100000\n']]),
+    ('placeholder',
+     'any',
+     'size = %ROOTFS_SIZE%\n',
+     []),
     ]
 
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
