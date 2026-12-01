Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24421606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aGnBBGDO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0UwR+/C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED27680E71;
	Tue,  1 Dec 2026 02:39:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1v4pIXCv_2-1; Tue,  1 Dec 2026 02:39:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2686C80EBE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092755;
	b=axW0XqOdOVm6+ubpfggC9No9OZIR/CZs4QJqIDLB4hhmQPfaC419YHagnNVhXloPNmPT
	 KUhLOGyUBLRYr2/9mvY8wy4IlGTt5OstguMH3u/WDfWDj2Fe5rdjKN0mDKsO1/qH0WCrD
	 wFR11uX5qJVHEWWV4Er/eOhXi9fvPNVDFmFkSnCE/wRuuNckhUQrF20DFoQhjPx3b1fBc
	 gO4sYajtXrVs77M8Ti6XUkS7BH8md3T8z9A2oeEsbBsFDAxXK35jU7elhnFXV4ofMqSW0
	 dCgk/jcCKIi3dTy+zyzND2KE/Mv9XedLo2Jf10W27+HBUQEqPmeBbqliAZ7VIbcaDtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yIEyrTgUJOzhI3imEowgEZPTZQs47LkctpT46DnxR90=;
	b=AoeLF3qjyP8/Ix3Y4+DzoIJNqeEnXboK9NZY4ft7xwNkUYly1W/MMHE5UVO5WBXbOvBi
	 5MmC2RhggyIuZ3XNDLAyv2kF9TZwsjXlahNXOA56QX1UL+wiPkjbyPROneQoge2IWsjlS
	 qElpQ1usOMLVwWecQU04maT5lIoTo5KtOXmQKLnG9ii5FxXvcwh1fZNmgnqeN5iqS3WxY
	 mp6WaH+s59LxzMr8qOSursNp9tIsYVSeMhTHmY/YWPWVCCQdr9ZIinh9SA3/aAfSHixNS
	 ihnMgRvndU5RoRTrCZDSANO6QzCTi8VSlTN/9h/ZdvcTz3aBHmIjli8pULcADx1irdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P0UwR+/C";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092755;
	bh=yIEyrTgUJOzhI3imEowgEZPTZQs47LkctpT46DnxR90=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=aGnBBGDOvOkxDelaL3v/p3AcJ5LzM04aKy4vqhpCYdj1HL9Y8XoXChQpNyy8VpvFR
	 FJnN/jjVJAvLOCJnPARw15QRML7nff70p9naXfHgP3NrqY2cdHkKlrhGHREFb9yeQz
	 KqBxIItbrhtnrLfzdc+Z66KnwFBp9D9VQgXCNPqgu0Rt0yNYydeM5IxquRluVjlPzv
	 y0CR5MgCHqgPFsn/TaeZ11l7DfkQgux1SnmSmUBuTCyZOxnE/8ryte+l378k1zUkQk
	 NnfxBNeIxdje/gsFD7Jno1LzFumd51zrwKPMj8iUnRN++UYYT9icNUMiJcbkzoCOHI
	 RG64hRIr2XsYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2686C80EBE;
	Tue,  1 Dec 2026 02:39:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E5E44325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D6B0780E71
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9xYTIofAlx1a for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:39:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30D4E80EBE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=P0UwR+/C
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 30D4E80EBE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:12 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4af81963f35so7994911b6e.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092751; x=1796697551; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BJb+NkvUhuhI507RRYTyOgyiRgoamf122TBSk64WTdA=;
 b=P0UwR+/CHyyEGeSxc1yIPLO7CHh+7gjrfXJ4zOx7YepDD7RAR+0iBuIIWOUZ8YhPfN
 PdB6XTCAL9vMX+o/2dwz2SutGIpDOO3NrFyH+FuMTzyAheGKAyNTccYychJwQj6UZYKM
 7288cRckxfEjBPu10DerlvALqxynJ2NHndxHjJyKCu28uUwB2W9pbXaaMPOoto5+CCdr
 1ySQxysVXs2AOd22JnrltTkMkyw3r5VL/JQfpXtYikyxut4H5GcRlR/3VOWKdOIx4cSZ
 bdPxo4+li0KB6IWAMQOJsvUReJFCSU2qTUSbFIogpdoS0an87G10GPhTg3YUbTcwDuld
 JBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092751; x=1796697551;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BJb+NkvUhuhI507RRYTyOgyiRgoamf122TBSk64WTdA=;
 b=tBXcSHtbQ2BZpuSNeiNkkgSxzlovkAp+UwQjzquxvLkVRmjnyAz6RG9FIfkaZh+2xS
 PohB/F/4huX02TCNYxPQik5ENniru/cSmQHOVYBIwg2h4wo9RFOjXI4OuWfERhm6NXWZ
 IyWPlimCp0ieZOfNvQjEJaEWgqOdHzvr+ueHCGVvj9CCMCqQnKeDH35oWfv1EcnIbuw9
 nirbYJu+aLqKcLUho6dnSmTXoMA612FxOwlOLqeT9qETOwrkSqpZrkHJrY6YW6JQZFzJ
 FZfwi+NPRkH0FihiBR+gxsXzQIIsQBLYLnzbFhsDjq7yoMOy4XHu/Dyl7nX33JEf2vF3
 3osQ==
X-Gm-Message-State: APuU4Z9IUYz4+Xxh09Hodad+XaPDZ7UKHGAq2goEe28njjT6rkivLtbp
 j85kxVKIh40o0rVBT0LMRDdFtA/reZ+N7Mszj9VenqEc1Twsn+d48iWmOo+U9B0rTxo=
X-Gm-Gg: AZFdTZffsfQGLiJLJWa40McbsVwoynzlVanh22+z3jMbfWLOKWbYG8LH9e0UDf8dvWL
 JlU4lXDivWpaHVC95XiOyeg7+Ju/rKD1zepukQeIwI0pSp8qO8VnHOkI+1Qvwj7r74igeo2pZw1
 EiJ/0LgKyrxPVs/Zp32NhYMZ4JvDcdwF36TIJQqMCzwiPv2GAXM4kIEb5CHVG+0cymNW9CO0zT3
 kEVcigmgNeEA7e0A1ITeyvnir/g/iXP7+hvQmffEFVEytdQUs4ge+wY7li25LokTIrQmUPRReTf
 06XidGNnHvLRO1O0apaIG/nd2Ca/ZLqmS91KBNbL++SMYDrDw9EPnOlXqyNjAkHmLMNlHd1aFLK
 15asj+rgUkcFU+i9d9ux4KwTeOIXeG0ugPylq9b9fhIz8NjyTqrm1dnT+ocsn13kV9ERDi+9kNY
 fWmFhgqTlrJk63/28KCnrjFiuSqn/Zg0Deb+O8GMXJowFFDuUrKBzGf07QNxLjICRwsKLjQkBdm
 YpXiy30oVNV4RLWdMglcNE1YSAdZPCG7YGV7VVkSpP/jZwUtEBbiRbw5kEv/oaPaG1SD6A30ady
 bFWwSTGJuQyUGRONzX5655/Dmg0kPxwdS1XkCbhQ2evxCiSFwAhNF2vsdUCDpdnNOiCJ0lo77U2
 4jtyklSsHw9TXLvIyGUTLyohhy3Zt2eKbzkKKcA3qdQRq0OM6GWtiEmnw/V7pHC6gg23wHTk0an
 YmgWCc1THEaBIH/LpjnrSOFzA4KoXA22Ujj53mffWfSgNM5sr0KFJ6klLQ8S+QCZUGV4PePoYvQ
 wAsxYYETIvXdvtJtdF1BXCbgw==
X-Received: by 2002:a05:6808:19a0:b0:4d7:17d5:6c9b with SMTP id
 5614622812f47-57a06d19fcamr37106806b6e.9.1796092751479; 
 Mon, 30 Nov 2026 18:39:11 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35e5ab03sm26230282b6e.16.2026.11.30.18.39.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:39:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:39:07 -0700
Message-ID: <20261201023908.1875763-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-pyicu: fix linking against
 ICU
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>, James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PyICU splits PYICU_LFLAGS on colons, not spaces. The combined -L
and -l options were passed to the linker as one search path, leaving
the extension without its ICU dependencies. Importing icu then fails
with undefined symbols.

Keep the library search path in PYICU_LFLAGS and pass the two ICU
libraries that PyICU uses through PYICU_LIBRARIES.

Fixes: c15e60c106bc ("package/python-pyicu: fix build")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pyicu/python-pyicu.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-pyicu/python-pyicu.mk b/package/python-pyicu/python-pyicu.mk
index 002f572b18..c26621c846 100644
--- a/package/python-pyicu/python-pyicu.mk
+++ b/package/python-pyicu/python-pyicu.mk
@@ -15,7 +15,7 @@ PYTHON_PYICU_SETUP_TYPE = setuptools
 PYTHON_PYICU_ENV += \
 	ICU_VERSION="`$(PKG_CONFIG_HOST_BINARY) icu-i18n --modversion`" \
 	PYICU_CFLAGS="`$(PKG_CONFIG_HOST_BINARY) icu-i18n --variable=CXXFLAGS`" \
-	PYICU_LFLAGS="`$(PKG_CONFIG_HOST_BINARY) icu-i18n --libs-only-L` \
-		`$(PKG_CONFIG_HOST_BINARY) icu-i18n --libs-only-l`"
+	PYICU_LFLAGS="`$(PKG_CONFIG_HOST_BINARY) icu-i18n --libs-only-L`" \
+	PYICU_LIBRARIES="icui18n:icuuc"
 
 $(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
