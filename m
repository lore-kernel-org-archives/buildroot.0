Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1D9606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=og87XaBs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Eb1Mf4VE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AEA760AD8;
	Wed, 23 Dec 2026 08:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uGK0hTsiym42; Wed, 23 Dec 2026 08:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72FB160A9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016093;
	b=VSXsD5X3EWH+IRrDXX+gkSwNMze+RoSdxKIS4voS4kqpF9opIGxQDN8kyZZTONf9o/0m
	 3yQ7H7jRTUb8/CqLyUy2UjMKZWm/VKa+9IY3SgYpA4OtJXXHS1gcAY7CEucGWBcKy03rD
	 +rIxs24nJA9StJBRvj9wNim4jHZ1M/XyJhVMOv1D4xOzWaDhRHuKa4KYU44MsEqa5dBDy
	 0+3yu6PdIXf2k+KCrCVbO6nlbEuxxuDlhdq/opxNbi0WfGkAFmUemPFPVYyXHxzi5TgjN
	 +/IhgmarNxN9yen8DRlO4P8VwXq1dijbpGCgfhGRvYG3bGGzWhX7nOswSY2Y2l040ZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=tsAZzo3VxDMiZaFwD04PDird0+E9x2mCAcL4Hvq6ZzM=;
	b=iZx75Vm0Vq++P6dPFN8tAsGwZgnHyFFqzaIkBFsakwTPv1GYlb2zYpUcJW5wlMqhz2eN
	 RDdPOvTZUrlJLP85nXAV1eSOvYG6aZ6cBpWYp/1iiO6eNjpyToKfHFIyXybsPyRJno1s9
	 Xo8PAnCLgVg5uaVIU3p191FIOSgGXycownnJrXJmNXW2ahilZaOYyDyCy9DKngYK9B4c0
	 wi1Bm+FCF1M+H9OrKtBtvOI3Zh6jpnTQ2TGeRAIgVEnqBEetNfzvW7Pxt/3o9fZOadMwx
	 O+t6Td0jxlXrCbdxZdCNv/tscz5gnlEIt7H/JkGn0qf4FJh/IiuzOBKD7tkOAywg9eg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016093;
	bh=tsAZzo3VxDMiZaFwD04PDird0+E9x2mCAcL4Hvq6ZzM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=og87XaBs85RFbEVAXbPs6F/GKHe+Gl+IH/VUVvv2UAIs1WI6ffr9XyGF5NjpPEYzh
	 ob/+H1FsPMZvhDCQpqyRcRxmPCmeFaam9SrWO3uZrJe21kxjyZaI7O7iNhi36Z4mhc
	 YUTlZV0gHNCnJD5Ur8w5CVhi4b5RRgY2YcmRIRTn/gk1B1r91F3fLnU5GCu/b50vTc
	 iyIm6PToDzc0ahOJI8+W/Ex7JSvQbWVaYbJd9mt6Wfr2Z621+Lrky6E6PQdT56TR5k
	 /SsswPH3t5L+uwujcGiPr0aQLdDn90UGa4GqIbrd2MxITdNuXKs17DxlC5Dg53IoLR
	 G6evuKUaZAV0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72FB160A9B;
	Wed, 23 Dec 2026 08:54:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD8532F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B37C280A84
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1OOWuyjgruXO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD2FF80E95
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Eb1Mf4VE
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD2FF80E95
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7Qx4WJ66VShgI7Qxh7vF; Wed, 23 Dec 2026 09:54:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016084; bh=u9h1kr4ci+1/VEjvJ7mDgoQ4f60StXvaeAsigr7ueCM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Eb1Mf4VElP4YkXZHJy9L15E76nl5pIRgXsYtFR6thlF8VCQLxYDtxERC49laAIEHG
 mtf7dPQ68nASObiOmIid/QO1VUVifOvotzjOCqq1B6vJO9ZIgY23kYhCV7RjGI7Y2G
 IwUA5ZsSYk0YglUOmmsHbyBU/OUJlH38cBGZXCCEx+M4IEM8PNVOh0h7pN676NgXjH
 G3sQ+BOZrhK26jc1YVoCrwUjW4Gj/jxINN5nd8lZe9Ergt9MHrdQ75d3JQQy4d9rNK
 FaxYyZZC688LNFhHcCYlGFD2c0cEWpTrjNlEiwhBKwjFOEwlZnR9I2Mr2UvWRJd0p6
 bYhWQN4bf4Rvg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: james.hilliard1@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:44 +0100
Message-ID: <179801602179.3730859.12502646755295588987@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260519204422.744236-1-james.hilliard1@gmail.com>
References: <20260519204422.744236-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJZepIjjnbhld6ZAUtIw0Plm44MkfaQGL3/TeKpRWoBwGDBEVjJSE15WTjMQUmQH3oJ9dHw42eaHXuEWKDK7GNwLZE/CI/Gi3/0VuZkaPZwWV38KJ6Ud
 bM2D/7hB6tAFvtRKco0AeV4alEeaj7ch11rTbkJS9CuO9FKrr5pkiMYnnjLRquzWuUe+TjYyjYiA5+mnA3MiEVr/YqFwiJfH77H/gBmdDouz8XFK+dfISQPy
 WEXZs1ii+ayxZAwybn6o/fYgatSq++qvqJDrRXPfnw8=
Subject: Re: [Buildroot] [PATCH 1/1] scripts/autobuild-run: add support for
 --branch option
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +        if self.branch:
> +            return self.branch

I tested get_branch with the multiprocessing change applied too. A
worker configured for 2026.11.x returned that branch without fetching
the branch list. With the override unset, a mocked CSV containing master
with weight 1 returned master as expected.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
