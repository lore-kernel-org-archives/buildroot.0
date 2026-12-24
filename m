Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B1B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qM+he5d7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gnxEpGLq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF03E40B77;
	Thu, 24 Dec 2026 00:05:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8e8Rw3590QjE; Thu, 24 Dec 2026 00:05:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 10A8F40B9A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070735;
	b=m9eIYw+ZrHh9VC8JT1BzlSQ5zfRqtqh/LZf6Ahhg9hbrVxPzekB5FzwBswd3ZJxGOnpg
	 XMoMRiKcTvnxcGN5goYD1RCXd9Ot5WNTk4FgrJZCHv2OVuHH+PnF2hlgEG/nVARynMNCd
	 cyxgIhBqlidKch9hCcvYAIvdLNvjaldPgF/uj5gzIf7VOnuyoPWyp4KbTJcBIQZMbxfGx
	 NxDqdp1eFhooUnON6A2rRIFhGm4duTAJF67IFoJCe9uhWDpu71N8UC0ONBaLoZdoCCYKu
	 R138fcjJZIFeSthL9asr0ie4FkvpdhsUBaUi1IkqdKKv7U23xn5di81GkPViscOpHmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=h0LyLWnJTbzCKe3xqghNvjXWYEYOGCCKabCuOaeI+vc=;
	b=aPwZQnWR4xYd/RlxjlRS2Cy2knYnNxYy5vzt8x0pTDS/1/V4MliCAGsPTKiF8p8wt4Q4
	 5S54v8r/NUGwSILcZFv+bAmJmQ+pQTrLBvHEcsY8ryOU4brLJNRvwYbOAPrugyBdnl0bc
	 VIUjPtan/AsllPdUjF7pRHaJi3cdyDcQcLHNYYw4YOqyEt8D1JGfPAXDQ3+3lOKPd+8AI
	 BNDIUFSslW6EToc5gwuSZmBowo3HpkSTxVyhZb0xFz/AYH7my+WTMwZxil/9yQ09Ar+wB
	 Y87me0XIun0dRcifnH6Y7peP6reGiuMUEkZMjcp1HqB2sBhX/Qpxa9Y4FZau5DBts/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gnxEpGLq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070735;
	bh=h0LyLWnJTbzCKe3xqghNvjXWYEYOGCCKabCuOaeI+vc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qM+he5d76sI0/AxkRVRaq/osb49em7hQyIc4kLKMPS7hGtQy2Vh9/El4sHjvtbBrg
	 UYyPJh7gDRB88C3nAg4pvzpbJ1IlLG2J09EpZsR/qip0rMd0/kyte4XdpI+bdScTbX
	 McbeKKZuMrwZN9Rm7gPjkjzETqSG/bsbZLcA+QNWag5Dk2nT4cepq7ZdGA9uMIsth0
	 M/Gvhgr1TatLIHlO55ySvnun4iZiiuf2RnXRIW41DI3MAkSske09l0Vl8SczY30YBM
	 PnA7WcEaRMQcRyiyoUxqojj6bvlsZ7IjlYUyfbZ4m0CQh/Pa9QDiT1HkRMH+7uXcPC
	 cGYFIKwcN+fIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10A8F40B9A;
	Thu, 24 Dec 2026 00:05:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4657B1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 376CA40B9A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xsQK74E5yqoA for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 293CB40B77
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gnxEpGLq
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 293CB40B77
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWKoxqBHnkTaPgWKpxQvEf; Thu, 24 Dec 2026 01:05:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070731; bh=04x5E79T5TarUObM3DxCtVavSM/qRTuVxNYX56eXvAQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=gnxEpGLqrbWIplqDa/jk97u99Zi+dKYlKzCERiWCjGquGcL07fVZubqqUhw0Pk2OY
 2/8cxz08k8ycH1Y7olOSpMQg11AFa3Z/Pb3Tat0l4puRlwZXfcJ4JicojZpA/RVYxl
 DRuniq3I55Jaa9JFl8qdKDZnaDqQkNqVhv4mW/VcDWJWtHnTvV7LErgtLQDjtGySPo
 i5UdVKPx5+M7kidQ2HH/3oVEMtqyUECQ9KNTTE6XJJ8ylbQOQDccPk3DmIM8W+OgC1
 biumzn5pFuImY4X+gd7a11U2z6hLOEVU6ssquFG/UJ2GZY4nzyJ7UlvhWRf/iAzIWp
 TEzZoFauXH+fw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 01:05:19 +0100
Message-ID: <959f9d68825345df2f27204185f17624c1e5c51f.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCC3jVRaXGmL4U7WZkaNg2G/mZmBI3i2gKEA2MOQvSlqRDqvDPEkfNCUwAqNUsL2ZPc+8ZGpE26oRbjSfhf53y+6yOsE0q2oUZPQbuPIbwbi7jEmjRDE
 ccFR9LF5eGrFoO9yBVQwgBG57R6IMfv5o8FGHM/O6Uh/6anTy5qAbuUYImPB/SKb3ZfCVkrLCUO4bntR52HxvJmnrND1qgnsYZCSZ8EqvVI+qYTA94ath4wO
Subject: [Buildroot] [PATCH 02/10] package/luvi: link with libm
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the update to 2.9.0, luvi_compat.c includes lstrlib.c from
lua-compat-5.3. Its adddigit() calls floor(). With BR2_OPTIMIZE_0 this
becomes a reference to floor in libm, which the linker cannot resolve
via indirect dependencies.

Use the existing EXTRA_LIBS variable to link libm explicitly.

Fixes:
https://autobuild.buildroot.org/results/3df3ddf8cc82135ccc72e3882bb2e2ddc0b9eec2

Fixes: 040ab8155542 ("package/luvi: bump to version 2.9.0 to fix build with OpenSSL 1.1.1a")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/luvi/luvi.mk | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/package/luvi/luvi.mk b/package/luvi/luvi.mk
index 157d9a1401..8a9e7b4e49 100644
--- a/package/luvi/luvi.mk
+++ b/package/luvi/luvi.mk
@@ -38,8 +38,10 @@ endif
 LUVI_LUAJIT_MAJVER = `$(PKG_CONFIG_HOST_BINARY) --variable=majver luajit`
 LUVI_LUAJIT_MINVER = `$(PKG_CONFIG_HOST_BINARY) --variable=minver luajit`
 
-# Bundled lua bindings have to be linked statically into the luvi executable
+# Link bundled Lua bindings statically into the luvi executable.
+# luvi_compat.c calls floor() when built without optimization.
 LUVI_CONF_OPTS = \
+	-DEXTRA_LIBS=m \
 	-DBUILD_SHARED_LIBS=OFF \
 	-DWithSharedLibluv=ON \
 	-DTARGET_ARCH=$(LUVI_TARGET_ARCH) \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
