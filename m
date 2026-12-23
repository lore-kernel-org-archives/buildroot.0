Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35F4606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LhzplpiI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gpv/UBLa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80DAD608D2;
	Wed, 23 Dec 2026 10:11:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fJiS2JFOXQ26; Wed, 23 Dec 2026 10:11:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F6B160A9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798020687;
	b=b9ek474/bBkScYuWlPBeNk+L9EC1XnJ2Gsjid386TpK3dkvx6SLxCPcaVMa9fQBECBqt
	 gq56WfRa7BRXRNu3wiWUWgdAHsZG2YodV7DorRs7BXYV1TQrjHVWfPDLEDkFE4OZerVoP
	 9xDwNTR1YoJCcohNe2ksmnUq95BpnozZiPIGrfwiD41PSChvpWZYu8hiiUy6aAHGqf2hR
	 vsVI+SBKlnG3pwfXiHo5CpsI268g3G9aNnPBSH18zX7k/tH8D13e58HZDKnJmDqzQxjCp
	 OE4wFT78Zvmh82klLB2NdKS+vxQs9CvpTIMiUB68L5l0gWdh1R6XMDZrp3FKU7P7G1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798020687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=t1gIjC0QA9NQswA2cHy+bauXV2+1WmlJWVwHXDeF9vs=;
	b=LbrUxFDITHryiuNUa2k9Mwc5yyRHhWGz1lSoLsZxrZn0STrPEmopmRktr+mIAJjp5iGu
	 B9mpA1gD0mVD5JmWMTvq6mqcBC+wCerCutkl/gtsUVHupZDRBIROLAMD/EOCyuX1omwjV
	 TYlicA8++7CIwrEVxOe3Yk5n7iQURp8/wmMAS+vyCgjRD/lN4d33FYcnd/FsWD55/ZwBi
	 mEpY+gB44gMnsR/2xBCG1CQBZI1/mh/zBnMo7SR+X4UnOGSoXZHd042p9MAvXc88x0TBu
	 1/7OlaOXSpIIjOti3frf8Eece06F9Rm4SGkHGI7ZWAP6ghHhBou5Ivq6gkO7OlmWyEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798020687;
	bh=t1gIjC0QA9NQswA2cHy+bauXV2+1WmlJWVwHXDeF9vs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LhzplpiIWIyjR+V0ZyLcHiw3pGS7MUTcFj+KNYAUppjgp0mbWWo1o4WIeHfzKo9e9
	 BuzsstbFHXH4d6NhOcudPgotJDGIIVf+o2XloOrQT1LVG1lq5+YkUHkDEt0RltHYAq
	 XlEZYLP/PMW51U66uYROBR8xN8WvfKGWHgR4qT6Ppt9MHFQR+xwG14+vJwmUWfAAJd
	 QN4FAChaDdTXDFY3/CN03CLx96He2091US/JP90QOT9wyc7ZEUHzithxPHm1sRTvud
	 QCivhlCxbLvxrKThGEjceThzyHAtuJwzBLuoHreUfwnXRarcBYE/WvTPnkhCc19TRf
	 6KRu9rZegcFdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F6B160A9F;
	Wed, 23 Dec 2026 10:11:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 64F4775
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:11:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4AA9B40B09
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:11:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yegyyT7yWjuE for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B3B240B08
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Gpv/UBLa
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9B3B240B08
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:11:25 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so868725b3a.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798020685; x=1798625485; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4LQgMNwaIN2JCZ0czf2Wkhg/ddi0BHidtQOlkLroyiw=;
 b=Gpv/UBLarxaM+PPbAKJ1JR3KXiSi5dS+za7Kt4i9+ddCwZGdbtXBQDu0g9VRfTvAGi
 xar4idMT1l5sqA/NGE2Eq3XilhhchqqSO3rMW0qktTYyYXuylWhyKrq5rlCOKLJOIwh2
 PS1oUnXZabk0/jaQwFTpD22RDJ3duJiEbCrBgtX+MpYUUN2TJ4YXKcwzGnAXQe/Qz3ea
 D++HBjd/6e0FUjhEMaxJwB9RabATljs71tXinb7NuYHBpJ7UiKw8PzKV0uzlDTpFd5V3
 T04ie3FFvSe2Y7IhyrTg/PaP9EnA9bP91eOqhoDGL6brO088PgLg4mrj+l2oCSq5MBeY
 S0JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020685; x=1798625485;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4LQgMNwaIN2JCZ0czf2Wkhg/ddi0BHidtQOlkLroyiw=;
 b=fpoWmOvWzmcsQd3DIvjeOzi2q5oRuYzIgCkJ6Bj3iT1r+nUh9Ork8EXNCK3F1RCY78
 VdILtoLrSvg88ozOLl7TZmzEHOPSImg6F8OXBvEcwfoIGW9JI2LvkMAyMYcqTZOZD8NE
 /4nmKesxqLra4E/gZrtC0b2JczB3TtAQ9yB32Vi+bbeUnt6tJwOay3FcOoRO3GWih/LL
 GdX4vTk0WwylpXq71LbXAkItm3LYiVSSMfRZrpqPMxgFf4NDc4raosURbUhAQkX9Xsom
 Tboc6E6vXhCYTBpZPYMsZqp/8IAdcoLWYzhrffxb9pgY2VZ1cH+nyVZDc+KDXXbqW5Vy
 Oz2g==
X-Gm-Message-State: AB4q+uGvfZny6FLdprXefyFC2Q5kR+E/SQD5YWwL6bLvKA/bXhjnTWgj
 rtFlj1foROhyGyMviOX9NhDqTyeQXg2d5leDY/pEU5Pro0jMCg+xE/xS9I6XPg==
X-Gm-Gg: AZFdTZcf1QMdwBRu3atOHZBCw/6il7GUP2wGCjSV8btQXOfOJiwSrnM1x7c94R7FVkP
 itG24Cge6zMd1rs6E8ACVh1WG3c2hO7iT2fRVcrWZ5cO6aux4nY9+2rCC/DovgpsNKTtPF/itdv
 NA1av4/sVnFHirMRYB1me4oNO+wUd643KFq/PFlWHVQMM2Ty37aba6Ll9dM13uYkIGg28W1Xc9L
 gDVX4PSjg6l9DL2kvLKdHcinw30MjAmw6W5fhcN+IM68TCVn8RGQe9YHmGHlQjb8ZqBZ1bP+OLJ
 d+lZ4NghG4Y3d4OEIPo/xTqUbb+cQo6Bh3ST0bUGz3BAV84aUpj37aH6aDT8X3zKbZa20iTVxdP
 /yammM2nAjH3wbvTSTKO1KY+X8JEfH4aGiy4vmYRQsVanwYal/lIgqMdJpA5yH748vwc+2Yxsm/
 7ZVzpJ4WoFiTTNDWsSSTsgjhVSOH2CkSsI4hWKzxRcBInZIkN6KxCuKhBrk4eQhr8rAhAyP9H1b
 NTaCsnXKScEJMw8pzOUZoHWC3fo9VgTlrJyHNSUnbHSsdfk0dzMN9cRmKLe3Z1fsJEqFLBpMw9G
 bwCI2N4kFfMtGs5VlN+jpC0A36p+RUQIaWK65PA8ruAXejhTxseNXhhVF5l3uJ+U61O6rWFhlxZ
 gdoGuJsIc
X-Received: by 2002:a05:6a00:27a1:b0:8f2:4aa7:fc1a with SMTP id
 d2e1a72fcca58-8f274dc1d0bmr4902957b3a.41.1798020684620; 
 Wed, 23 Dec 2026 02:11:24 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246252457sm10562995b3a.22.2026.12.23.02.11.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:11:24 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 15:41:19 +0530
Message-ID: <20261223101119.2487008-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260309070741.34152-2-chakrabortyshubham66@gmail.com>
References: <20260309070741.34152-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] DEVELOPERS: add Shubham Chakraborty for which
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v2 -> v3:
  - Rebased onto master and added F: package/which/ into my existing
    single DEVELOPERS entry between package/unrar/ and package/xterm/.
---
 DEVELOPERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..68a08d2b93 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3150,6 +3150,7 @@ F:	package/lsof/
 F:	package/pv/
 F:	package/screenfetch/
 F:	package/unrar/
+F:	package/which/
 F:	package/xterm/
 F:	package/zstd/
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
