Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF0E606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JS1aYxoZ;
	dkim=temperror header.d=git.sr.ht header.i=@git.sr.ht header.a=rsa-sha256 header.s=20240113 header.b=WHYoRvqX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A82EE606A5;
	Tue, 29 Dec 2026 14:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3oIRiCDNFhRL; Tue, 29 Dec 2026 14:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C07C6606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553468;
	b=CxtHkQ3s1ZMADLJ6pagbDbQMzhWojn9pZGQy6Xnv36d07Ok0KGgV5/dK5FIkanGgfX6u
	 Q+U99IPJDcNUqRG8HWC8gx8CXr9alrsTkYy/dlqunFE+lD3qlaSk0xpopsm9M0q6EO5cl
	 8+3r/9B5c0/WO4zYWzfOvtZW68jeS9OjwmQeaAN8RkAtD45EzGP6NwP4N8E006EOaPkow
	 8kW2okDB68L3L42FAba27HI9hc1SLW7JTq1caGC5whZLsfU6cCZbkkRIlFcjfY8et5eqe
	 Y75AWvBsLxLI3NMvCB7smoj1HDgMqE3iaSjuzaxBkRU+9Xx9T9FnkPLTtiwiUc/b8Zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553468;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:MIME-Version:Message-ID:X-Mailer:To:
	 Cc:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gYCKhKyeTHlOVxcJsr2hSIyfD2cFiVje7v2q13r357o=;
	b=A3sBFk5r/0lx4SzkGxLbWwRF40QGPAGMtuB2jRhuHaSlJSbiHmqYTjEtVdByFF33qC7n
	 fwsFJJxUo1LY7+N69tJ0fL3h2bpkyvt9tIdMJCz24uhqzxfBOEtpBIVu+r/TKOS5OQKXT
	 kz0yGDaScblKVTaL/xbH5MLoYWW/F6oXSmbRgzcwUIVpBpoSIiSIaf6pGKs8uM41S5igh
	 QmiSSC/69ABgRF7YY7wwgRgHzWGekiVaDCQFPoP8SDFdqMONZsrCfHts2IFfTW1nBzLgJ
	 Z3mkMFDl5VAe2UciClRYaf1irDdZuLSXJlqQYIPRiStzcWk5PSqz28uKGPyvisu1mOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=git.sr.ht;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553468;
	bh=gYCKhKyeTHlOVxcJsr2hSIyfD2cFiVje7v2q13r357o=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=JS1aYxoZ/4cQA9ZCDNxNjpPRltlQUxSr1Cnt5GRMCauSlpmh4DrtXM8s8KbNccMc4
	 BX4mKAZ65U/cgRVpxCes6ebjxJiTxL6pNNQRSe/ToyOPx0foIO8G52HbPltPInA+/Y
	 QdEOQ27T9r5bBOpkBj/jvDSZP7pPgOUZ7vpsdky1ICxz+LGTjGTjpVFAdJj2qNL4+j
	 OlmZNF0G2TB7KalXAmZE6RqXuLkZjZDnNquk4tKUvNihYCbA+n7SfT17OfxBTrhtF8
	 v56vXYCJe+N42Nhxyg0uk9uTjQ7Ow8vnjbu2WCjpiEYlCZUKNydhwFAH+1CKun51Oz
	 Ux6UNOtLwbRYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C07C6606BD;
	Tue, 29 Dec 2026 14:11:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 918EEA0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:11:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 82C7F606A5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:11:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G6kI3tsJLguz for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:11:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0FA1D60672
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.23.81.152
X-Greylist: delayed 387 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 14:11:04 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=git.sr.ht
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.23.81.152;
 helo=mail-a.sr.ht; envelope-from=outgoing@sr.ht; receiver=<UNKNOWN> 
Received: from mail-a.sr.ht (mail-a.sr.ht [46.23.81.152])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0FA1D60672
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:11:03 +0000 (UTC)
DKIM-Signature: a=rsa-sha256; bh=YMh0iSNog0WT0d54ZUXkMQGv6LvI3CTRPLEsLDkj49M=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:To:Cc; 
 q=dns/txt; s=20240113; t=1798553072; v=1;
 b=WHYoRvqXel8JxF4qb+tnT+Isu0AHV0qaYVGmbhuabEdcQAvc4KYGPwAZpK3Jp+h/ONBASbks
 b/e+LLfZ61azLMbySGxnKnoyLCb6FOO1m0UlW8ln1aZFGTcMrQzOPSQ885EKPUyT0cZdwZKVqfV
 icZM12WyAuF/lih13nrOBGgNzQBifc+X/MJwP9LWUddsShCZhjEbD1HduxCBoib7Fd5PvRvfgmU
 5S1o0P8pkIZ34iEqakv4bDHuE47muGomqzvX/vLM490luNnQiU+w+s8mrDl9dMFqd/VtqrNoBm8
 P4yh27XP72eypLlCn3P/jwdJwOATaS+D6bec5iE+NC3eQ==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id 54E56235EE;
 Tue, 29 Dec 2026 14:04:32 +0000 (UTC)
From: ~ysi-camerona <ysi-camerona@git.sr.ht>
Date: Thu, 01 Jan 1970 00:00:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <179855307230.3767.17531364873984843933-0@git.sr.ht>
X-Mailer: git.sr.ht
To: buildroot@buildroot.org
Cc: giulio.benetti@benettiengineering.com
Subject: [Buildroot] [PATCH buildroot v2 0/1] rpi-pinctrl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Reply-To: ~ysi-camerona <cameron.auser@yardi.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_96_XX,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a follow-up to the initial rpi-pinctrl patch submission and
feedback:
-
https://lists.buildroot.org/pipermail/buildroot/2024-December/768409.html
-
https://lists.buildroot.org/pipermail/buildroot/2026-December/819579.html
-
https://lists.buildroot.org/pipermail/buildroot/2026-December/819662.html

Cameron Auser (1):
  package/rpi-pinctrl: create package

 DEVELOPERS                           |  3 +++
 package/Config.in                    |  1 +
 package/rpi-pinctrl/Config.in        | 10 ++++++++++
 package/rpi-pinctrl/rpi-pinctrl.hash |  3 +++
 package/rpi-pinctrl/rpi-pinctrl.mk   | 13 +++++++++++++
 5 files changed, 30 insertions(+)
 create mode 100644 package/rpi-pinctrl/Config.in
 create mode 100644 package/rpi-pinctrl/rpi-pinctrl.hash
 create mode 100644 package/rpi-pinctrl/rpi-pinctrl.mk

-- 
2.54.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
