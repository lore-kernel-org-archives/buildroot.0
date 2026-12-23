Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1852606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZkCT5owo;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EcrEtuWe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC77060B09;
	Wed, 23 Dec 2026 11:32:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CBsMP4s2zoQO; Wed, 23 Dec 2026 11:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87CFC605B5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798025536;
	b=NXf2PvRiSniNw4WzA2l4vgu/ks2q2AGxk+6U2DLNKdGyY3fXha2YOTJCmR6mFHATQuS+
	 srk0soc8OfC5VIwzwRNYSzaOMTY1JpYQVPZvU/XqwfXaxhFZe1yRa+VH/Xa2Ok6E6oEdB
	 rSwjAvazovestpV/oo2VV11CkGNcgWIzxs88hsobMBgQgClgvxoUFhjJbOMb7Cm7IVtW2
	 iyquIF+Q9LIqSVd9o+8Q0N+0corqDH84kOQIdzKDE19lxQN4HYvUM0VWp6Sb7m5GvUerX
	 EtLCU0UCU6h7e9W/cby3hRpPxqPijg1yxrkU/vUOQO89jQhRIs06yC2PJvftVgkk3TQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798025536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XKfTdBvrc3j5opTKcPUG4YAWYXvFZaaZ/xXFWyAOWWs=;
	b=S/mQHndAKGxmnCkPT7qKFWgyU33OZJYxl4WTlMqYQUKwctF6zkt+k4N33g2KxMava2LL
	 O82xzmXxet0tBOW3nZUt/AzGaoa5JlYFxffz6cGxMdoLw7l15+OMmwqL+CMnY46+isiy3
	 I7v8w7qBcoslAD2yN5lHyqzecfe7ubSOcaOmbgLLlGShMSjPdv+/Yet2HnAfdMw/tSzAn
	 TxIdZMbwPY1ANjaKGgsOAUjAXYFL2SBNy3JRiR7vqX10z7QNy0r7T8CN7DLAAKhSPfju6
	 FDsZhZ+8WcBTpItxcamPVcl71cmfi8eCAbpyd++gV4SkqmdK872aBp4ReKtyJPgigUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798025536;
	bh=XKfTdBvrc3j5opTKcPUG4YAWYXvFZaaZ/xXFWyAOWWs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZkCT5owonWhknEvHQ6X2t52hkbulrFT/+jRy/fBapHTPAzteHFbTaVaa4EjNHcew1
	 9sXaIDkCehhUvcjkz+/oDLa9QL9VrXgpy4Fw5QbdLIr/SrhP1jWz+q11V471Ks8tGJ
	 3yaj2iv2sEVTlcq4XjJXSQnaoZgQcw0Os4Pf7hngBZI4VjZQggbYOBXjjB02PVNaAN
	 Utt3bQOo8A4xczhCjhGmipkIWU7XOpCjKMoI6EqblN6g2EumB8myAZ9rbHYTlIgKRT
	 sfeyFjt7FhpwhdjL7nF3NVbsV5BRfddNWBUDJjZ9JkyCO3oVd6p8aSt2nRzTueEY8D
	 g+l3fRc0s9q9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87CFC605B5;
	Wed, 23 Dec 2026 11:32:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE8402F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:32:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C410A402E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:32:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MMiEdqKz2T_6 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:32:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2134C401B9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EcrEtuWe
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2134C401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:32:12 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKZmxTwboV5J9gKZmxEtFT; Wed, 23 Dec 2026 12:32:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798025530; bh=o+mpRsbriaHmUeW7QsNa/h1/qI/fesk8Qy7h8lqlJmw=;
 h=From:To:Subject:Date:MIME-Version;
 b=EcrEtuWeuKSBi5iQFe8raC4XnorV59z7yDb63Y0pUm0UPFezu0Zu+gMUsaE6ypToC
 Mnbt/kAIl6jUQcaScINarJb4wzNyfDkrExOdY1wu2xeyYkyLfiEO7qOJQXaeGmOvUO
 ylHpKq7j4kkfF0vFdV49f0t/DvaU6/LvJ6oRqHtaGCC4d3gyl8j9Yqm48TrAGhx7me
 7hs1n8QNPdMNgjVU4lioEoEK+0SxyS4FjCnIHzs05cI08n79JUQdpEwNxVyNnKxBWr
 ewXMjdv8U4Mmvl9NPY1KARpaBjKmlqHhfknQrzdkP5/OLANGLqiLjLCR5+wf/r710D
 F5ooIT1eB6Hcw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:32:09 +0100
Message-ID: <20261223113209.2081033-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO219R86Nswm3pqRW5AxKeNpqhcdqXFQZqzwePHzCh0uvlUCJLmLQsezYTSN6dSGWRovWA0JLbG1vY/1qr7PLjBJJjH45SXlHAStWONHwPmYPXzcmlrW
 jGW2pyt+i6ceLqIsLLr08syQF9Uj/wXfstlnwWDzZUTzG2Msk1Ts3UQl3Kfbij0U5unytYTH6uSfUkPyGG8zVq0mL1gPMiNm1Eafix4r9ueUFxqU9HH9OpEY
Subject: Re: [Buildroot] [PATCH v2 1/9] package/libva: fix build with
 BR2_SSP_ALL and without PIC/PIE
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I misnumbered this nine-patch series. The subjects say v2, but they
should say v4. Please review series 2738 as the replacement for patches
02, 03, 05 and 10 through 15 of v3 (series 2682).

https://patchwork.buildroot.org/project/buildroot/list/?series=2738

Each patch now identifies the commit that introduced the issue in a
Fixes tag. I'll leave the patches as posted to avoid sending duplicates.

Sorry for the confusion.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
