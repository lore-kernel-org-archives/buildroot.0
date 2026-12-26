Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED1A606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VXEmDsUj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5VEWj4W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48A7360628;
	Sat, 26 Dec 2026 17:48:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VLgJTkVcZVmg; Sat, 26 Dec 2026 17:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 99EC760658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307296;
	b=YcezOT1ybj1CCOkrLG+LPoZRbIvMjDNm7U6pz+fYZub/Nu7U1O68Lf6FObAhZzUP+isp
	 dzFiJD57/3L2l3rFn6ub0o3I62QWOyYis8sL19pmtbFHQOvYB29YTLgrbOJBUId95joib
	 UiQ+Bpc8aPMKD9G1w3KPamSOGNfuLCQSy2zyNFZ6kEMNcB3MO2C5sfA73C5R6i05Q2Jhy
	 aViJqTtFEXfRzc/haQMAjbtkKizbAAlw3Jov48H6blQvi3+KYCe1WRcrvSFoWzgBYfbqI
	 xCjgDhRpBZrtHWgoRqn8JiDj23ZUB3viZTPEguCXyHhrfQzUMaIaEhDhx9Fc8JNRSew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=oFyBNGDSN8BYa2x0OYeNRUWdyYeGUfzuWwpRmZMUqjs=;
	b=CISWBSXbniR07DNr5BRNBGET7zZ09ht+1tNrCfD6cVTvL+sNZyIO9A3UfYMW5zVWYEg6
	 7qbiY8W3k4/2kNrKtsoXhLUlV8sYPCPrscFAgQLRO/KQd8DmOiPOtSV7IldqP5ROGyyAn
	 BWnj+Xs1BYkp6kcQWG0eTliDzn57HxcQ4vBa9z6sCJqk0IM2itv0IDCNa7Azs2zJ5MHWl
	 jIO06FTpmU3IyP/7M4AyRr6Mww7ICWU+vBAVFefiXTzxBcZc1Km/+pvcN8UWwU2eeFedm
	 JT6PWNamw8lBOdSX4xBvyyFvqS9tkBsmGiphsUmkim0PyFAnH2olID7xo1AewdRPBKw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307296;
	bh=oFyBNGDSN8BYa2x0OYeNRUWdyYeGUfzuWwpRmZMUqjs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=VXEmDsUj5VeJdEL8macDFKJSgzxBLHVMAlmDhri+KzILpF+pv3CfCZcQWpWnsaUI9
	 EqFJjsQfYfkX29XZkCTZGOqJ2oER9Hr8gAI3t5OCcaG2DcCM9lkc4k9q4+YABSr8Z1
	 3ZUWVvRHmK6N1QIU0cHAzkcN5uf4n3/8eRQbxl27TO5hB0ZEYNiShDVoiAC3GSReKN
	 rzLNkkQHKKNQS3FGWPxBM0amE9bmj04Hw+3TTH4CshH1jm1kqOpPOMkUZSx3xe0HkB
	 ZZ4SwaE3MvVMpNd0UyFR7BSOlG5rtSEGZzz4b1w6fycz6uoOSenrYgPVV8qK8ZttRo
	 R2qNl+CzflDTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 99EC760658;
	Sat, 26 Dec 2026 17:48:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B18BA2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A281B40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01gPNyzEgfD5 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:48:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 68A04400BD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=t5VEWj4W
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 68A04400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:12 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so2182396f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798307290; x=1798912090; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CgkmQSsLCLt0s/OkPN9ixNeMZDrn9TdhovI2n4DJ0w8=;
 b=t5VEWj4WsyuIHpSQpHXZbizu0zqHEkDCXd9eefYZLDQoXDKcp8MybuxNkKTgoAyRI7
 T5HnUmp8p8UN4Jks89qbLBwbE1xr3wLdOrxt9Da/AJz2Kz1d2ieaQz58KTvjGqudtTBj
 JmtavPcuU1p1p082IZFQlI6BHLGyzMfHz5I0KCurNzviLXPeefh6I/qxOot32SyPHK+V
 +YwZJcmOkMYGIOECngGM9zLJEtSxSKnIeQHXFIWTZN5yDRMxnZw0QhO2e7AGieVMz2DJ
 pGbKbgo9C8IUmKTTKZXu9JF1lN0b72ZsmbP4FCvEjeYlH6RwaMMupDDeh7KjfV9LSJcI
 BkKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798307290; x=1798912090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CgkmQSsLCLt0s/OkPN9ixNeMZDrn9TdhovI2n4DJ0w8=;
 b=pGo4UjNGkvgPFWqd7K8urSBq/R+iGUQ+YPHKIXV1Vd5FNFvf/GkolNMjo+TrcvwiCX
 2Q7oJwntdBOKElLAZCLSNTJa4oX0Io1F0WsdIjD2g4oE+kNExCydnURfTxVp5HEuXmRV
 whzfHNboHhJgSKreaJ3hhJZMkggXjRpoygoHHMugcpsnYZ1uZukEAA+sdiUxEXHHKHzA
 d/u9CV/ZaJsOLtk+3Qmqdi16qxwD+xaJaj4HkQB0o6pR/3FqEmzeg36DsixD6lxRuu27
 fqhmlKDlpT5ELSzSZRc3uGLZdeeGYPoEhUXeht2j8v3cy3zmcagNUdUqPccTA5YahuJW
 /Fog==
X-Gm-Message-State: AB4q+uESonnRpg8TX95yriQDRK+cyzFtd0lAXDNoAcg+LH/2gS3MsWaR
 M1NwXXdn1xe1lRm1B7YUk1ffI+hyGPZFGIe+Chl8uyeWzLawBOw2mEwdY2KioniO
X-Gm-Gg: AZFdTZd1++s8wPvZ7rDsOFM515Xdoy1n+PjxgF67ByfYPs/+DgHyue4WGZQgsKv2uhi
 60pmi6csBxanBX5zvTB1Y56yrGsMYX1JmnBxkPS0ASZguSKKZDd7i3NYdU2StGhxpP6YOWr9028
 pcAlaPxpqhXc442LfldKeHmZ/G2EY2rfZF7yYISQhTZTgbHz7EuNCpPVor6GEUEYijP6tXwfyRF
 thVfmznrtCPbvGEiNimHN0uHaOvkctY6QdHx9tJRJYw6kxU14LRiFROpf7Fon2juifDG+1xvyeO
 InZ+spwXzROJmeQnnC3G6GsKs+0vXHxTHz1I/NOQQdVfRB11FpvjV4CTIrrj/RaSYXW151mY6Xj
 p3bjaIRKtZSnt4QDwrWS2lZdzMpILSYHiEHn/XQU0/dizxcKzqlXjAVnRshvJ5Jo7JIMG8Eo+/B
 DJMRRnACjV57RrVCYmtIbOk2ulyDs0kG51kwxAWy7KUUlT+mXy2OZyh9tOl/HeIIE3Gq2BiieFP
 TG77cUyo0ppD/jS1SF7nADnIrTvTYtL7vV3sArCABXKV2/7spQCkaFpK91O+8y0SWRcYO4gFQcE
 pyfxk8hBzyAkWN2awf/W3yBEWINCd5DSiKQCeqEtgYVSlheYQ5m0uiQmChOU+iSNSEUv57zcVnN
 BIuTjGUuuRYiK31S4cw==
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4f00dc052a4mr20329409f8f.30.1798307290236; 
 Sat, 26 Dec 2026 09:48:10 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm26564839f8f.52.2026.12.26.09.48.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 09:48:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 18:47:53 +0100
Message-ID: <20261226174753.581875-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 7/7] docs/manual: document board readmes
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The manual shows the board readmes. Say in "Adding support for a
particular board" that a new board comes with a readme.md, and what
goes in it. A readme also holds what goes beyond the minimal defconfig,
such as the packages needed for a graphics stack, so the defconfigs can
stay minimal.

The chapter on the asciidoc-document infrastructure said the manual is
written in AsciiDoc, which is no longer true. Say that the
infrastructure is kept for br2-external trees.

Both chapters name utils/docs-to-markdown, to convert a plain text
readme or an AsciiDoc document.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
- patch 1/7, the script it names
- patches 4/7 to 6/7, the Markdown manual with the board pages

 docs/manual/adding-board-support.md     | 15 +++++++++++++++
 docs/manual/adding-packages-asciidoc.md | 23 +++++++++++++----------
 2 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/docs/manual/adding-board-support.md b/docs/manual/adding-board-support.md
index 8f39450a7d..a286a749eb 100644
--- a/docs/manual/adding-board-support.md
+++ b/docs/manual/adding-board-support.md
@@ -44,6 +44,21 @@ create a directory `board/<manufacturer>` and a subdirectory
 and configurations in these directories, and reference them from the main
 Buildroot configuration. Refer to {ref}`customize` for more details.
 
+Also add a `readme.md` file in the board directory. It is written in
+Markdown and tells how to build, install and boot the system on the
+board. The HTML manual shows every board readme in its "Boards"
+section, with the defconfigs that use it.
+
+The readme is also the place for what goes beyond the minimal
+defconfig, for example the packages needed to get a graphics stack
+working. This keeps the defconfigs minimal.
+
+A board readme written in plain text can be converted to Markdown with:
+
+```
+ $ utils/docs-to-markdown readme board/<manufacturer>/<boardname>/readme.txt
+```
+
 Before submitting patches for new boards it is recommended to test it by
 building it using latest gitlab-CI docker container. To do this use
 `utils/docker-run` script and inside it issue these commands:
diff --git a/docs/manual/adding-packages-asciidoc.md b/docs/manual/adding-packages-asciidoc.md
index 4f218bdd2a..fcde4040d7 100644
--- a/docs/manual/adding-packages-asciidoc.md
+++ b/docs/manual/adding-packages-asciidoc.md
@@ -2,9 +2,11 @@
 
 # Infrastructure for asciidoc documents
 
-The Buildroot manual, which you are currently reading, is entirely written
-using the [AsciiDoc](http://asciidoc.org/) mark-up syntax. The manual is then
-rendered to many formats:
+The Buildroot manual is written in Markdown and built with Sphinx. For
+the documents of a br2-external tree, Buildroot also has an
+infrastructure to render documents written with the
+[AsciiDoc](http://asciidoc.org/) mark-up syntax, as for packages. The
+documents can be rendered to many formats:
 
 - html
 
@@ -16,14 +18,15 @@ rendered to many formats:
 
 - text
 
-Although Buildroot only contains one document written in AsciiDoc, there
-is, as for packages, an infrastructure for rendering documents using the
-AsciiDoc syntax.
+This infrastructure is available from a
+[br2-external tree](#outside-br-custom).
 
-Also as for packages, the AsciiDoc infrastructure is available from a
-[br2-external tree](#outside-br-custom). This allows documentation for
-a br2-external tree to match the Buildroot documentation, as it will be
-rendered to the same formats and use the same layout and theme.
+An AsciiDoc document can be converted to the Markdown used by the
+Buildroot manual with:
+
+```
+ $ utils/docs-to-markdown asciidoc my-document.adoc
+```
 
 ## `asciidoc-document` tutorial
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
