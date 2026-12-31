Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FCC606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QIRhV55u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=dogUfFZa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8535860707;
	Thu, 31 Dec 2026 08:24:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cqHoW1f_ZvfT; Thu, 31 Dec 2026 08:24:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AEA2760666
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705463;
	b=Z+t5EmjN9bKVZbesUwupIw6i2elo5NF6fyY7qi9sC2YqgX+TTj9frbUMZosmhRnHpilx
	 ZSDfp6451oGPv8jMjNI/9MdfeqpfD1R5L7WchkeE+Ys0hWPFU/taR+nr4CKVDTZzfZXew
	 nUy/FB8TKUSZ/om1qeTUxaK5n9d6gzOBDjmxQ1MKaFBeQavCVUVFkv8lV+cSt0o6ZkMjR
	 uWHs2gChtKpxhLA3N7EEhYJSTHWKR/XpPW/Db2XAVEN6XIa/RW8BhKh4V0LuCTvJp77ne
	 EIcU/4zW6Wz9gGDjLH423I6hAxtW+2P8wxhNF5sTfCbx6M5Wqppesc/QkESNtuIWGhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705463;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=b4n0W26QhXL8L8WU4SWgZzPeohdWa7y/K2Y+t5Kvd8I=;
	b=JCqVI/00m3QXoeHgsxc5xTbkQ2jJ0mPJHSFn5d5fNhFn5QiaULcDR6pTok4HI0SZz/fX
	 L4Zyo7en5bykT49vpeDrLOF1okVkJBxajWVWK8ViBZCYBpgHOUKVYcV94N+xME0SObmlE
	 fHwoozFo6MWUMFZ3tIH9fnJUJkh/f50g1F/3P5CV+Nq0lvBNdrHXD3d7YJBX8SrfSVoBb
	 DQazxXwThy8TIXDFfa9Gq6ACHSGVgBgibYJxd0YD3M4F1r6VWa1+nJqWCkLdiWESAhV2i
	 7P6mXNrTzhmlo/miVAGDRFL+zDzTt04vr9z0uVAFeMw0XPrzhCCJ4ThBwJ+Nyn/Ukjg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705463;
	bh=b4n0W26QhXL8L8WU4SWgZzPeohdWa7y/K2Y+t5Kvd8I=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QIRhV55uAI9DwgYPsMC77QVPm/Ew+BZpFWVz7dLFSkAj1+qU2ayQAYMLKgZkcodW0
	 MFBrNtryb8awDFUZ3wI8S3cpMC1KL3We2JyRbJNaxgLm1UASsq4dEcm+mF5DFIC/4z
	 jZAQP3s0M7CPKDVCqH7f5aWctQdXByZF8kEC2H+PpQ2NADfBT5O3XyCcwqBXAl+sQE
	 z71gfVjDsZZh7VXicisJe4M6bjIO15T+XyQZbXMHarNO1MY4uHBfj3Yi6lHex9tSQU
	 Cs4GUdMlX97zWHfdUsLnDst9fCdyzBdOKjHjZ9BJXte6mstG6SGDj8elNXni2F4P9E
	 UjKQl98D8dD7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AEA2760666;
	Thu, 31 Dec 2026 08:24:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CA7E72DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF7D6400A7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G4MTtkXJmFg6 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CC59440042
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=dogUfFZa
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC59440042
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705432;
 bh=Nz2LkTjceyaCHHLb3HmAbpMdTM5XP/c7uxQzXC5MFFM=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=dogUfFZalVikMlB6LbqhMomr8QyMj2LAn4PH1ZeTZAimRybKHMp9nvS1Q2r0aXdCH
 Wx4XSrjpH5CtvsxVeKj1Ja/DHHFphrXI96ie6NAbW0d/lR8mtKu+7f2FwmiLLvjQN9
 RrL8FxqOlh/2bp5FyogRFzsbHQehZT7Mj4k4IsBz+klOF8RV20EYXgcQrHx71mm19l
 dPROzydsMCEJF8KZxyXY0U5AdTwDlmVcKctwjYe1/yFPeaDulLDmQcmAMnqARPz1TB
 KHOC9D5mykYmrmhiyG8JbqxSQsve/9lEF667RAvVr2aPecoNRa8LEndoOaKNy7/C3d
 rPY0qv6zV5vOg==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 u2nfo3esHYwowsOPRFyNIgSrHOsWr9egVTl+AsKQdbq6hc6H4SX5M+FMZI+eNq5UfktYTJdaEPh
 SM6J0+dV+chvhxlmMOCMsNrQfsgQA/51QDIq7tTRxGhPfZaHcvIZVPCYIgbLvqyshHV6I+I7hNm
 H8pdyvNYDwFxpy8m5nnnglCQfR9ibKafiKNq5P5xnBF7SAoUbJo2V2IwTVCTDIcvcwAtFk8/mi8
 e/pSkfqcqrFFd9+FZgIkEuGTcjrSaJp/uMIzV+5XNr8ekB1wHZUXh8YGhHAhIE2arYabLv324uy
 b95B9S1TcxJDO2/uXMEiZy6JftYpr+eb9uvTImVOCyXyifdKwhOCoNVFjOK+C8rvSHSl3DLkdD1
 GOQGF/sDw+uwMF9aecg4efJH3ZJWucidPsTlnc5743PAm1MvTjKYpNEVgeyxHtgn0n8e0GOjuvy
 kSSoLGPxzsK3cAj2egSLciYbDmmTO9GJ1PZcA6alRRM7lH8PK/+VdRLL+hE71E/fD3aAvC3SYmK
 Ws8RvUWdJTCHtDZ+udYqwY1OIZNy0KSpFtEJZazFGCe2nKV8RxuDN0JIbadMqaHjiMzh7q68VCU
 M+SZbw==
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id D6893A4C019D
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:23:52 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:52348)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBRw-000000002OS-1HeD
 for buildroot@buildroot.org; Thu, 31 Dec 2026 09:23:52 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 09:23:50 +0100
Message-ID: <20261231082352.1181326-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231082352.1181326-1-bernd@kuhls.net>
References: <20261231082352.1181326-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 3/5] package/kodi-pvr-waipu: bump version to
 22.11.1-Piers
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/flubshi/pvr.waipu/releases/tag/22.11.1-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-waipu/kodi-pvr-waipu.hash | 2 +-
 package/kodi-pvr-waipu/kodi-pvr-waipu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-waipu/kodi-pvr-waipu.hash b/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
index 24d714d566..596bb45f71 100644
--- a/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
+++ b/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  c19dfc78d26b9255b4650f6e705d4af46a4c5f4cb6fc0c0a1961ea5609f8285a  kodi-pvr-waipu-22.11.0-Piers.tar.gz
+sha256  6dd81cbfd3d53179153f40cc88886140e8a117f1d50881293a73871e7588b090  kodi-pvr-waipu-22.11.1-Piers.tar.gz
 sha256  4202d4fb329f58c83ba921b56d7071e37f7df3f15b3820a3a04ef8eee49f54d2  pvr.waipu/LICENSE.txt
diff --git a/package/kodi-pvr-waipu/kodi-pvr-waipu.mk b/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
index 0c6583073a..f038fe1671 100644
--- a/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
+++ b/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_WAIPU_VERSION = 22.11.0-Piers
+KODI_PVR_WAIPU_VERSION = 22.11.1-Piers
 KODI_PVR_WAIPU_SITE = $(call github,flubshi,pvr.waipu,$(KODI_PVR_WAIPU_VERSION))
 KODI_PVR_WAIPU_LICENSE = GPL-2.0+
 KODI_PVR_WAIPU_LICENSE_FILES = pvr.waipu/LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
