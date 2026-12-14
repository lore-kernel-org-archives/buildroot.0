Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4119606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 23:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=beVyV697
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D27880DC2;
	Mon, 14 Dec 2026 23:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lk7B-fzTYIhj; Mon, 14 Dec 2026 23:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC0E980D5A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797292150;
	b=StOXoPXbM9njEL6V2OWqdk9G77j7/quVYSb82v1yFsDfFUVP7UtmdbP4QtBGKTZ8Ru0n
	 yysX2rh/z+zhkB83yTHb8JOfeIaFQF1aw6DMpvkeaUQl3aefLrvtJEO0yZ/2sPvPawjVV
	 CE1AnMkPgeeg4xIHPEs4iLcurq1WSMmexw3UoVtfANmQDrq+Qtc6spYJkr/cO8DVsIjon
	 ScM9t7IwYz3FLYDy8M8LxIDutcK2DPAo25iTSuBmqn3/GPjRYXOBvU5S+egW23U2o2knx
	 48555u6Btf3svi9cCksN5/e4hiU0BQ58NokGEc0OKn34GaiyRwoaL2yC1SR5n2VU36w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797292150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=EWOO8xQvRoE8Eyyp+OWMZ0t6IVYHhHDyaeEMGePYzK4=;
	b=RfYIYNfD2ri4aN6dktpj8y44ncqrpMkXJbgX5dvbnNufc+zA+v8bEEmv3gKDRjS/6HWb
	 iL/MEhwBUfBfYy38fiEDoBmSVjXA62x7JVCxcoTkQP3i3uT9M2vlHDzzyVj2bJwuEjwUm
	 QFCMcv92p7q3Nb3PNfhh2biXdHHkf8ooeg89vagMmWCrUbBEKZr5OaTXQs65xBOMBypBX
	 mrC7Giko97xphm5y84cAlxFM9Z84hCybsWQ7SPqZ/frjpCnLzhVe3qGsUzMrwptoF4OWb
	 MFzQ8J77aez+/D32BYN3em9+DYnCO6tBNqdC8zRHEDD9WJ3xGF9vE1oWzMTnlBM5nNQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797292150;
	bh=EWOO8xQvRoE8Eyyp+OWMZ0t6IVYHhHDyaeEMGePYzK4=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=beVyV697xzOq08flasTvo+1vmbW6QUGLUD8T35VqSgfX9lqt3mmA20UK8UERksvP6
	 o5Ebb8P+FAp8zUuvKG79sUyfksJzGKs/ANEEdQPhJiICUplc08kWf6AR1PaHuG/q/S
	 BE5jQQuTQiz67FNVqdIFN71OSr/jkPLi60kVqmZGxIKoXtvw2jFVcrzxN3uoa82D/v
	 1HEfyMkiRFh0xFspaQUlOdjiqWVwqzuQFSqLfDrdNj8K2zpwjTXU1PqKbHIqGT4x0u
	 McI+tUU/RCmllp+Ti5FJj8gBjxM/JD/j0fpwc2W8tdap6b6V43hUIqT2O47DCFbuMd
	 XnNIFtfiqo8pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC0E980D5A;
	Mon, 14 Dec 2026 23:49:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7D3113C
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 23:49:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ADC7180D5A
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 23:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 323GhVn1peB4 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 23:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D6BD580D2C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D6BD580D2C
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 23:49:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797292143; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:c3b0FHZsFbYyfcCjT1d0gamowO+u
 8kbLalzuAk5OE6e3QOVsyfVH3AO0qbX34fNvbwEYJUok33MUXAuvaEOUcbleyAP/uB5sDYjk7Jc
 lhwT7cnjqo56ZaUZwZ0V0uKtOx0R1JvnxzCmoOq2oKqB+xHLqggtGv36sh85yOIKCyzrHWrkrf1
 jTaFbCJDo1i9SiQi+GEzJevPl2XIqtbDxVrrpRaoxTKR1UIJnd8MHM9YbzIg+a8fnDMfxIqaiuu
 RpZHLDKUv+zTTaXHYlfevqZXwJOAPcYdS9GX5Ir54ZgUF33sQaZZkC3QkyZsNiGNZNll9k9UMyx
 9B0SVTjQKsEffg==;
Message-Instance: m=1; h=sha256: +THYf8sUR2TyIleBPHb5vcQV3NEcapXTTSRxjDE6hVk=:
 zQxoRJXDJVHD21CpWYOltfRwsEctaKFtWFTGBhrVRjU=, sha512:
 2j00GUT7ktDrT3UbxCO+79OUdBMz2Ev/vxQVns6iM9Kjcz7S9DbXnRmbuwBLvXt/JjYCrOaq6M7wN8YLne3GPA==:
 AsI6YHpPtYutGiIKEGTuTsQgH32Uym21FeoEyO+hHQbjwd6mCkaEC0t4aRdnR2uZ2WmMWR4j3VOpfcdkofpFbA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N49h5-1yLUbf3a1h-0108cb; Tue, 15
 Dec 2026 00:49:03 +0100
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 00:48:55 +0100
Message-ID: <20261214234855.3055562-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:5x7/0AeKcsOQzZY7teGIc7WWnxDP0cDXVrm3Kx1QLwR2RSTnGcZ
 ezwxm6VGWo9SciCki2lI4DW1y3wpgkT9SKExY+lurgo0TuRUcjmSDARlF9gFfFePkyc+fU5
 Zc3hRkfnntcfUzgC0o43ZIAGFcRrpgz1/2kQMxPVe5YkkyFoCSBJbj3BmWox4vunaGiUO8C
 Cfgzcmch5k6oglOCkkbpw==
UI-OutboundReport: notjunk:1;M01:P0:tiMcy8RJFBM=;znunBUjUqzCqOG5UiHFcyChEZIQ
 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
 +TK/sfcX4pPf8kv8/3Aw4d/Y1HKfahjWXHZrw==
Subject: [Buildroot] [PATCH 1/1] package/python-distlib: add dependency on
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>, Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
("package/python-setuptools: remove obsolete wheel dependency")
host-python-wheel was pulled in by host-python-setuptools. While
setuptools no longer depends on wheel, distlib still does and fails to
build. Fix by declaring the dependency.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
 package/python-distlib/python-distlib.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/python-distlib/python-distlib.mk b/package/python-distlib/python-distlib.mk
index 452c969471..0c03a92447 100644
--- a/package/python-distlib/python-distlib.mk
+++ b/package/python-distlib/python-distlib.mk
@@ -10,5 +10,6 @@ PYTHON_DISTLIB_SITE = https://files.pythonhosted.org/packages/45/30/f92307340139
 PYTHON_DISTLIB_SETUP_TYPE = setuptools
 PYTHON_DISTLIB_LICENSE = PSF-2.0
 PYTHON_DISTLIB_LICENSE_FILES = LICENSE.txt
+HOST_PYTHON_DISTLIB_DEPENDENCIES = host-python-wheel
 
 $(eval $(host-python-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
