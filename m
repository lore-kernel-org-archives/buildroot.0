Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7CF606A68A
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZOJsQLvl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FjDWoyC/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 736A760726;
	Thu, 31 Dec 2026 16:12:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5d7uTg8T7t2S; Thu, 31 Dec 2026 16:12:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 902B960707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733563;
	b=mCKeDi/spXcTz5bRDdTB2BovqIR95WD3HIi5eZzAIqHOJZEglda9ldPCvyvs5Pe0igEi
	 Nilq9M7YGOAEsoOWFFBF2EvMutKFPjoWvNojOMIBUWkaqtwCQUIsS6D7CG/heyxugwOoN
	 fT60TV1VtQK8BHO/ZPkSt3K8OEr003RczqAqI4x00TOCp6See4/EPWZay2gmJlc95IODR
	 5AQ6ZCC2OOatyaJb/+ZQ6ecPwx8S+cb52Uidau/Rp8umIDdbpXMhJ8xYwco+Qy8N/1wQ4
	 b6iy0QepK0doIrBh6LW84IYi4q1xli81NKtbSp5uDVBvThzhiIu/oNjGayG5WSQNnAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=m/UG3EZbQ69HBXwuRMIxiXpVwggQOK65aBjKeM++sVQ=;
	b=kWv6WpD3bUOtU53Mcf1UeV1dUiQMim1rlM6un4f0ibNBGh+aCxDsloNtvAI51lXqZC2g
	 EpF/stYs8xHtWCk2oQ7ghpJOybN80BAfbEMUy8pcEAEhY8RkAws5+qyTn5r7oNxJNxxRH
	 bf1Jzu/1RlBnFdNW0NTFjvm99Dkb/piU84M4toIFp7nZ+7BzKmTv8MYgtANrv5vsUlYJT
	 a2ZvaTNNZRM6YUcXeICfPCPKnk78YlT4p2jQ5jPu1gWhzbc3I+g9g2vBFuXlZwWEuAOYl
	 FZbHbE53128sPPY0Z++m+8zy54sfdi7Y2iZI8h8SM9GISCLtShrtq1I0h3RxmaadwYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798733563;
	bh=m/UG3EZbQ69HBXwuRMIxiXpVwggQOK65aBjKeM++sVQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZOJsQLvl2ruE1u9FcYXyfRX4Xyd9JJuR7Kb1MmjaAa+8ebvDoqhyGybkXjOMx07kv
	 zT20sqP5EJuxJqHzKUy8/5tZMf+XjK/W76B+LzTwGbp4lTKvFbHxw0c/4XmqFbbYnb
	 jADW61hRkI1X6e9UR1/r3Enyr7GCUhy1n4XDZkRGFfXDRnAaQtA/ai21SonFgkG5cs
	 HSDlFbKqO3iawShRmnILTm+2CYzENCxYJ9StM6gaudFqgpPzK2NVnWJ9swehGmY/k8
	 lOwW34py2HT3cT7aoUgUGOw+xExCR5UnSJ2FmGUH6baqC6qUz6rkdW4ac19Elny2Xg
	 vdIwOHpyKnQww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 902B960707;
	Thu, 31 Dec 2026 16:12:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E1C09106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:12:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D357D4019B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:12:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UnA_98P9X7s4 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:12:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 21CB44018B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.176
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.176;
 helo=smtpcmd15176.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=FjDWoyC/
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 21CB44018B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:12:37 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jIlXx8hAP75O9jIlXxbxjg; Thu, 31 Dec 2026 17:12:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798733555; bh=reBIT3QVKZqKR+bfRo7YNe8KEOVLfPn9rjVeYA4uMok=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=FjDWoyC/tfCUrvQx05SLno1W8KaUngI/WCkvrKPA5rfRQFJUXgZr85CVGsHi9PnOU
 0xHE5dFKMT7yrUtVR3OTbVzrpkj6WbsXiSVJLyKccIdVX3S9Bktg8IPXPw/4zjTyoN
 Ib1qpVGwqPvaZT/tMixYuk+ORfqgSTfRPvefjFaLyVXZ+dxM7ucbZ4pm4fbT/jQzpR
 21Cukr0NF9NiIMF6X1Umk6rMouIrUQ/oKgnprhahGlW/h0fnPpX7erpGiaCcn+szkX
 MSV6nKlapjOP3Zl/TYuYbgAk0cNOUfkqOTN9sKudZrPW9oFERlk8qH+UBxNpPK7E28
 UurbngP9g/TAQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 31 Dec 2026 17:12:34 +0100
Message-ID: <179873355467.890454.701684148976006080@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA3MkNjOxLTfcz3SuVBhpml43zRNF/SukwSF2Oc/MtYq19eW4L3LaJpEDt9W8LCT3TDxRb8mq+EMjWi5T/Xnne86OvUDjKmr2SRkwXXYpcD7r9MTRAtG
 ui158gjr7xTcT4kXxZbbhAH0/67EwOHbiRx+tGySzu70WPzWeuHl0zbSo1s1LlQqPshpF+oYMjzAPXOgwTLMeIxv7ultNdDkcXUcfl6bR7PSea+f2uczLTDJ
 lp8kYiGWymSMAa5fypKWoJU8LE667dw3A153VGgKkrrIfkNEk0t8DlFkSXh/66qj
Subject: [Buildroot] [PATCH v2] package/lua-iconv: bump to version 7.1.1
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This release stores the conversion descriptors as iconv_t instead of
void pointers. This fixes the build with GCC 14 and older uClibc-ng
versions, which define iconv_t as long.

https://github.com/lunarmodules/lua-iconv/blob/v7.1.1/CHANGELOG.md

Fixes: 07f92eeb108d ("lua-iconv: new package")
Fixes: https://autobuild.buildroot.org/results/5fc58503f5d00420149e53d933e20d273d2316fc/
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- bump to 7.1.1, which includes the patch, instead of adding it

v1: https://patchwork.buildroot.org/patch/5174/

 package/lua-iconv/lua-iconv.hash | 2 +-
 package/lua-iconv/lua-iconv.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/lua-iconv/lua-iconv.hash b/package/lua-iconv/lua-iconv.hash
index d534295258..890d80f82f 100644
--- a/package/lua-iconv/lua-iconv.hash
+++ b/package/lua-iconv/lua-iconv.hash
@@ -1,3 +1,3 @@
 # computed by luarocks/buildroot
-sha256  fdcb6b3fdae53967451054a87b1c977d87aeaa88f2d9518c0e316efb777d65f4  lua-iconv-7.1.0-1.src.rock
+sha256  28a3bf67efdb6efea69234ff540f3f3b56f459ca2a95b0c7a380e2a4842ae971  lua-iconv-7.1.1-1.src.rock
 sha256  30227b9571827f3dfcdeb3830594fc415459d64ad7271e9954178d3ef58a9bd4  lua-iconv/COPYING
diff --git a/package/lua-iconv/lua-iconv.mk b/package/lua-iconv/lua-iconv.mk
index 23f4b31b4c..7ab90d46b6 100644
--- a/package/lua-iconv/lua-iconv.mk
+++ b/package/lua-iconv/lua-iconv.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LUA_ICONV_VERSION = 7.1.0-1
+LUA_ICONV_VERSION = 7.1.1-1
 LUA_ICONV_SUBDIR = lua-iconv
 LUA_ICONV_LICENSE = MIT
 LUA_ICONV_LICENSE_FILES = $(LUA_ICONV_SUBDIR)/COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
