Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F68C606A33A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bq/vK6az;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4zkI8Ek
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FB5440E1D;
	Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ritUbtaXamf2; Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1467540CEC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942380;
	b=rrM1WXuLywQtQc5SCxvb/+7cg0+4IoqlZdm+VNvO4BAjcv/FzjIR2jVU2GHTSz4De7b8
	 bw/dhsLzDS1h697aOj0kxn9PpFlDhDKaJo6GhMXFbySnbDt/d+SPAmDpRn6E07MNNZiMn
	 /tqkCi2RJexqF4KUFPhJUfLVhJ9okC2Fj6hAEZRvMD0tS30BCP0W51/FnPkcOGFKXOKzM
	 JOg1ziH/GFAjQ1BpgGvbih6R0Tgrlg4Xg1BNBYO9+3Avc1LliDDtMhw7HlKvguCdmj3nt
	 UBZITs0bGJFRVLInLpayrbQFvfot/39U2QXe7KvzzaTfMzb0qhE4snP75De9gB0npFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7iy06rb5HP4QSKkOO7z5Qz78J+QnbMpHPcJW/5jbA0M=;
	b=PvQH7lkvnCZ/tv9o1f3Sb2hLnaVro9OfsoP+0VVehxSKuPu2fuLujw4MSLbcmp7WUCzE
	 WMOs9al+lLeyx7v7XPsZUOqFsDYaDP21JF4CV74fNt730SArRGNtGukaiZ+s73avDn2h5
	 zdeCus7RwT42UGgIuZHHWytgrc+Y/y2EO7Bu1OYNYAQ0M8U8aL84WNpYf5KwgzMmGk61r
	 QdOU7yxaPgBwCdvvFYxP/Fzi6w/EuAUT4IAUIlrNe1PeVsO1o0c7GBtFFH5COwGcx59fq
	 1lw3etmMPablF2cYCoa6fVUCTyNZYfS1FnbRYQ0Y7NnP8EKpQghwbhVylhd9FIHdtOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942380;
	bh=7iy06rb5HP4QSKkOO7z5Qz78J+QnbMpHPcJW/5jbA0M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Bq/vK6azaUz6MuyMlxGY0oZNv03zrU/fIQ7GPV0TkShnf5LAAPgVA0jImyEOeuVV3
	 P03TFLIdvbctl6kHTqtCefj48MrG/6ph38aYKGngdVb1WoNpo9yg/+yQ9/ICR3M0Kb
	 cDJWfQ2XJbQVjBTiD5dBKn2gcRBoQzGx2Pwwv5RFzfTXP+tcPxaHF/Cx9i7eDAmIxI
	 XCI9rorEgTfzbJvdhQ5nxGAUqse5o9hhr5oiTNI46ipYQVC0/74E2SGDZ6RBNJOkEo
	 ftYjYVYjK5Roz1iyxENKBEtSCIu00TXCkiUOYPT9zkviMccDzAHTKWlhiDcvyvbDXL
	 l68NtpkXcvflw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1467540CEC;
	Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 55A3C364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B1F960B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jAtwYgCGzjYX for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 43D30607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c4zkI8Ek
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 43D30607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:30 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8470d7d430fso197588a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942370; x=1797547170; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YV+aSSJkoWJyf4PCOkIUNdFSAAoJthkQfDwD4ko+UDA=;
 b=c4zkI8EkOAM0wBajbsxKjJ7qPBoS3pG/rfRxj7Gw+JbC6mwJgeXuo09br0SVcRZhRO
 Z7E8J57bbkKIWLLMYhs8KZfJ5aJMGf7fSZrXrpcezw1DDXrbpidONkKAXxLtEH3ha7dq
 EP8hpX2dfTXcoidI3kic9L7txcRmRy21fBIKfcYv3Nb2Tot4cPPSdYRkIuXmakCH3SUa
 bLSwNEeM2QMLs5bn3PnxRHIUlpDHo4l31p/44WTr6RW4Oc7sLJ4zC3YTddWkqyzDuiXU
 HOIxF5MTqVBMyQcWVWo7gsK1XU+SUhJXSBTHu3WA9UymnbXc82LQy4ehYVDQxnpUQUkw
 E29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942370; x=1797547170;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YV+aSSJkoWJyf4PCOkIUNdFSAAoJthkQfDwD4ko+UDA=;
 b=U6NM9nxICq1M7fcSC+qyPXz1GgRZMqq24R52FM56M9+2tS+jIZi5VoV1SLLXVjD2Ef
 6H0tmSC+YelSoZrhNj16Xh6Lzg04AGOZp641ZJ9p+GpTzwC80sTm+r5MyXRTN+xHw92u
 j+FLuZVtyQmXlhkBXg9H7SbLPlk53G4LO7aRi/USpiP15kRqKtZjOQ9wPJkyEP27gHRy
 k/39NQN6BVfwnoLEBFU15DGz+8ShY/29KDOxqac2XPRzBrx2o3wGxk1c0lzbTt4J/2eh
 9l5ou8XF4b2pcH2lQWCR3pTb4bLloY3eGe6lr7vvyOQIhrbLkN0PY4arFavmIuV9fBu/
 fhZg==
X-Gm-Message-State: APuU4Z9DLzGQ4hFmhKUovqY6lEevCyDErJPYxsY8NKWHOuBiX4P/NPuo
 XcDCVp/+SaSO2m391F9uUT5HGnDi1Rxx2EIHLzJ63Rh8ivDGgBcBFWSQhpE0uiTiHPI=
X-Gm-Gg: AZFdTZd10+m2bZZMTb8JGUdkQ0McRfZon34P4OrQrDH0uRd9D3Qwkgf95DtRvi+tIec
 bnD5H8Osn/5KLrVTPsOODA/LaDmBcD6TJrFF545DDB5pNl6if1NZbFqs/2FmerLoZKCvjyXaOO2
 TH1gALlW7x+e9qD5rO5c52dX5XdUA5Pv2kmyS3ypWaPbiyCnoqQ80vFJqX1xOQa+KzEj9vxTKbT
 agAlrLeD5VTEInmC8/hduZQOenfs0/BB8U1DLD2T6ByNM2gl2thproFEigNFcS43mxfNwX2AKVn
 uPRutBhXQLGaBE5d8nUjjHzvbAN/0n50E8BeA1W/eTIOHt2f/qR3zvuxMOp83WjT2UtYzeQ6/+e
 vHxqQAIEwXuu7U1xJAKOLmoKjiaHNX2S1shRcW7fHhaNHz3iBZcTMpJK2Mj7USoIVghJ2Hr99lj
 CbUdk0NkMVztAqnSrOjH2SYOpirOrPysMpzgpmsxVjnz+5QiP8pCAcI45znxZ5Q/Du3vrPFYWd+
 YFw8Mrj8z+0eBjdPES0PQm4WY2lmstmGVMIO8PGPVrcgl6dnWy7vYU0NLFE4LtvthSk9MTeK46G
 DerCyCCCUXOX2HGEk2fBPditCCOrPfVQGSUxt+WW9tl4mr95a0Ri+xY0e6Ui48MhtSbO2oKXBBT
 g54Rccfi3ThHQTAtEJwuKbynBEuWuGG4OB5NPcepjsQ8vxnnqz2LM3sCuGvvz6w0rZZGoa+AgW1
 DzHUb2gC8FngRQGW4XUIs6lGIMtxDHschsWFWG/WuNH0BkPj9/KRgkIxFvA6B+bH5jGI9a9C+Nj
 3wA6FtjrZZbnC+S2BmQoPL9f/eHOgkJEPmfhHhvJ3Vo8w==
X-Received: by 2002:a05:6830:4411:b0:816:b03e:f9dc with SMTP id
 46e09a7af769-8645befa0d3mr1048025a34.5.1796942369819; 
 Thu, 10 Dec 2026 14:39:29 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:46 -0700
Message-ID: <20261210223840.3536640-32-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-socketio: bump to version 5.19.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-socketio/python-socketio.hash | 4 ++--
 package/python-socketio/python-socketio.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-socketio/python-socketio.hash b/package/python-socketio/python-socketio.hash
index 8dc86acdd2..b7904c18da 100644
--- a/package/python-socketio/python-socketio.hash
+++ b/package/python-socketio/python-socketio.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/python-socketio/json
-md5  ae54e4caee7a842ab49becb33add6600  python_socketio-5.18.1.tar.gz
-sha256  07ab0e7c94a52833a67af1dc05958ad6fb0de69adc87de9198a61b22588c40d4  python_socketio-5.18.1.tar.gz
+md5  54b0c45f60617e28300f542828d1dda8  python_socketio-5.19.0.tar.gz
+sha256  86a7119eb8c96ce647c12270bae3e7c6d7738cdfcd59715be1a4c18d1f57f8a5  python_socketio-5.19.0.tar.gz
 # Locally computed sha256 checksums
 sha256  c9e97d3dbc1fbbcdb4f7808b282cd646db887aff4f5313fe6bbe8d4c31405a9c  LICENSE
diff --git a/package/python-socketio/python-socketio.mk b/package/python-socketio/python-socketio.mk
index 6ed2e5f442..4052ead241 100644
--- a/package/python-socketio/python-socketio.mk
+++ b/package/python-socketio/python-socketio.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SOCKETIO_VERSION = 5.18.1
+PYTHON_SOCKETIO_VERSION = 5.19.0
 PYTHON_SOCKETIO_SOURCE = python_socketio-$(PYTHON_SOCKETIO_VERSION).tar.gz
-PYTHON_SOCKETIO_SITE = https://files.pythonhosted.org/packages/71/b9/4ab083267c1f8ece9a9e019808412af7c7a03321411a1263cd863321baa2
+PYTHON_SOCKETIO_SITE = https://files.pythonhosted.org/packages/28/e2/670852bd24d21e1499c08e99f70107624082b290a6859cb74c58ea18ec58
 PYTHON_SOCKETIO_SETUP_TYPE = setuptools
 PYTHON_SOCKETIO_LICENSE = MIT
 PYTHON_SOCKETIO_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
