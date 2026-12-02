Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1CA606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 17:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fzY1IgIY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=ehVJp+D2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE9CC810B4;
	Wed,  2 Dec 2026 17:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 44_ChE9QZwmf; Wed,  2 Dec 2026 17:37:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 33B4A8108A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796233057;
	b=EOHFYePpL+GSXp0JIpMZnTtheuZqjle7qVhHBe0pImb+gFpG0o8eQg+r9nJzhGonc/Up
	 w23zPEeu1dnNfmFCi8QIijAM5Zdd4M03jpjBZGa/t5ABm8tyrITS0SVJAasCvwUoTaDdm
	 twjb/mYRfoJOMrk28dFUHSZF/0yPqXTzXCobAjQ3gJT7UCcpksd+zVZEGLCt53cVCvJ5E
	 ptqVY6meqR0cl8uEozEErkAIUviEaR+eO3u36LuCvuhTCNfPFYqb4HEKGZ+u/1OYIZAQW
	 drTVUQrBUEKviiam7rgWtoj1ykZP3FH6BwSE5Y3D1p+S3m70dL017TI5+KyW5c0iISA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YoOFLJaLxa61hCPCsVJSgCC11MhnIKCPX5kqEiBYYZw=;
	b=iduTe3gRtiXWRhnu6Vh3AXq9KwF1mDqelrXlg+4CiHV8edWUqW0nbWYmkGbCPDXusZph
	 75Z6xFHQwKiTV6dW8FeLhkmW9kIdy/PLpFsxg+W90jwZkRv0flBO8EC22YC6vhZZ9YiUB
	 AChbLwAUTgvgXGefnkyzh4jnKEwfferjCAnqujsnpPW8BVjoy7TeOiCxFtp5B4dBkjbY+
	 jjpTSVq272jrRsx5sIuriG4ajQoxyrixsHDSA+0zYusqvs9J4XTH/KLpJWsvJoeuReKEx
	 skWQcpbzwLwBW7Yur3dJHYk8NJ7qN2UnEKfWWU0HszNU2m2O7HBSza5cQCN2U3VLSvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796233057;
	bh=YoOFLJaLxa61hCPCsVJSgCC11MhnIKCPX5kqEiBYYZw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fzY1IgIY1LASD6cWzKxNRo6YH286cwrw6yidnrJ0u8jy4GqWOiVItCjrGUNGphKFO
	 HMejwqRt5//oC8l/yU7FzkjEB1h5W8f2ogTIx13BRNWAtAHadvtYkggr3X1qgNuV96
	 EpzjSL9e6oB2u24UsWdiEgsRIMSY63L/sasBb1IGLYQLMEiEd0Hvh5fmTMsgwsv4H+
	 jn2PJyZtfPcGfZDyBgUrpfcU0wroHwL1tKOdKzLbY2tmjeADv8ALPkalcJ7185VMoU
	 HqBQqLdctlGWYe9VZ0dX7RU5sLJtHGAB/xMIkCaXQdxPO4SEdlauTHPAQb1gqcz+5b
	 Ym1pQvvvSVDPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33B4A8108A;
	Wed,  2 Dec 2026 17:37:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0673A2BD
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:37:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E0A6B4069F
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:37:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sQwlr7tKuZix for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 17:37:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AE254064E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=ehVJp+D2
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8AE254064E
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796233048;
 bh=pgC+OapUdgGx90GBIhwXkKjtwxufPDeFdv/fXT0bReE=;
 h=From:To:Cc:Subject:Date:From;
 b=ehVJp+D2U6haEbyNeQVo6E/JYFX0Va5uN8x69xA6e1Tt1aNZgRwiL88DdEvzXMeE+
 lik0GnZNSJmvVh4TOMRSlkMImhnhol1uJ2lFKO/O7NFClXCUoaNEl86+Px0qpY/C4o
 T9pd+D9EzaEPwZrGM0g9zD705OmZUq76ojn42LBJNPRLM89pnCE5mX5kVFzPQDNZ8S
 oF8diBZyx5b50PyOqbmxiXC1EiDQ+Xto/TBSOKcZIIAezogG0pBpiXnGnPFEe8bgAD
 EKbkzvFEOFW/ueC1kWEdsX3Ko9L6bCrs96H+9c42ml8Y06bDc5fj944qQjpNrZYAvY
 l1DJMFtP4sVJg==
X-KAS-Sym: v3:f51bdf72230551df:PYM8zdElNcUputFHn1u9Q4x0hUTgEb8W/gD2zAv1LAlLs
 Xpj9MjUH57flPdO6YcRYp5awC0EpeQPVpvnBdVMYbKoS9WhTnFF0SKeGfqvkVOd2wbIGmFVvI5A
 DXB6CKllkKhKg/hXRdBmi8asUj8ZPGqhvioFT3dPmGCxMKHEvm+psY1C0zSKn6hlZ/2UBxgFLMg
 EiFfcsfEJacoIi64FtYgFZ0eYr65EDKH9h4CNNXle8ZKAYdFBV5+C/kl+DZAxG5gjtdSGMr4knD
 TNGryUyxprEDJyzCJJY65hYAKTiTPQzHnCQ6SZ0DGnHkLr4CFoHM020ZSys7WtC9JNm9ZAUw==:
 8kfVGbPMKaDF+Xao58HtlRVmxszKYafBARD0Clh2oSKxDQjiKG9V7Y7fBPiQ9Ak7Pdq6HQ3TArw
 +/ZAQnRgTBb8KNEJVjf/uc6LYbrwIlMKYtnLFw2LpXwYhfFRH/3By3cmYQE7OHK0qCO5Hn56PI2
 r/RcSjftBGSmZ7KrimcW4UPFxLitw3z9TsiidkG1C/moJzCYiPqUPo6Rj0P4CSrBlDgNMqXOnxw
 Y9FCbfy1XpivhnwWasMKR/kZ42y1vNOXoLVGwxG5eMLFTyb01NF/74pRMRTbgpQbbwIDaQJNhxW
 YPsldPzoPJSNoecQk7FClBqSuYQoQ+9KD1+2y3yjWeb5xuMKyjsHPGeAqWUcikt1SLJoKLIcGLL
 sEGYfcKO0DBKJhLjSvcGzXAlJvSAygFSUtru2yNcsUSVvmqImn0eEayCnUTtjZKNoYOK/Q9/eoa
 dUeBoR6G2umv+EOawQq/sQvqvyZZiEcC0Azaz9CPmnXcOXHufJkzR9NsXaLOB38aTElIiAeYO3Q
 kv7YlX/D0x0kOJyFFCFb5PrP1c8JZ4B0JElB8DQXKsinulb+CbPvbb3DPQ3ZiNxI+Keucz9FKVX
 1IRV3rwpHQshtOPcCzw2DRgpJVf1smjKsOXMb5eh+o9gkXqP9+V7lXr2y/hFgqwV1hxs2GrjxpK
 LeCAiD4Rb
Received: from fli4l.lan.fli4l (p5b3a0007.dip0.t-ipconnect.de [91.58.0.7])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id A7658A4C579E;
 Wed,  2 Dec 2026 18:37:28 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:33846)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xYoGm-000000001AR-0KFw;
 Wed, 02 Dec 2026 17:37:28 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Daniel Lang <dalang@gmx.at>
Date: Wed,  2 Dec 2026 18:37:28 +0100
Message-ID: <20261202173728.117424-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/llvm-project: bump version to 23.1.7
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://discourse.llvm.org/t/llvm-23-1-7-released/93040

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/01d224a1aa78c34163540f31543a9b41e3f81a0f

test_clang:
https://gitlab.com/bkuhls/buildroot/-/pipelines/3141425331

test_mesa3d:
https://gitlab.com/bkuhls/buildroot/-/pipelines/3141426947

 package/llvm-project/llvm-project.hash | 4 ++--
 package/llvm-project/llvm-project.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/llvm-project/llvm-project.hash b/package/llvm-project/llvm-project.hash
index 323a1be76a..429ee5937a 100644
--- a/package/llvm-project/llvm-project.hash
+++ b/package/llvm-project/llvm-project.hash
@@ -1,4 +1,4 @@
-# From https://github.com/llvm/llvm-project/releases/tag/llvmorg-23.1.6
-sha256  d3b86ab29cfb4445a6652e5c2642ccc75e04e38084dde3701d323320f35a31da  llvm-project-23.1.6.src.tar.xz
+# From https://github.com/llvm/llvm-project/releases/tag/llvmorg-23.1.7
+sha256  dad1251bcc0b96000c6dc68097b571b7de9794cb77c30c0adbd35d297de6923c  llvm-project-23.1.7.src.tar.xz
 # locally calculated
 sha256  8d85c1057d742e597985c7d4e6320b015a9139385cff4cbae06ffc0ebe89afee  LICENSE.TXT
diff --git a/package/llvm-project/llvm-project.mk b/package/llvm-project/llvm-project.mk
index 6fbaf98b36..394a2ff053 100644
--- a/package/llvm-project/llvm-project.mk
+++ b/package/llvm-project/llvm-project.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 LLVM_PROJECT_VERSION_MAJOR = 23
-LLVM_PROJECT_VERSION = $(LLVM_PROJECT_VERSION_MAJOR).1.6
+LLVM_PROJECT_VERSION = $(LLVM_PROJECT_VERSION_MAJOR).1.7
 LLVM_PROJECT_SITE = https://github.com/llvm/llvm-project/releases/download/llvmorg-$(LLVM_PROJECT_VERSION)
 LLVM_PROJECT_SOURCE = llvm-project-$(LLVM_VERSION).src.tar.xz
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
