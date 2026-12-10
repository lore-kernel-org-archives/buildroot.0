Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C137C606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qMqwYzvV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=itjy/zAW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9999360B3C;
	Thu, 10 Dec 2026 17:31:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id opm1rIM69QYa; Thu, 10 Dec 2026 17:31:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DEDE360B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796923917;
	b=RtqtGlhNwd9zHQ5LRI4TfX0exNtibQf6tkIQI5nBVX/+1Q4DqIeqcdPsv07HZSzAFNnM
	 7Q7/OT6QvvUA9ce9QAlxTTYllIXZaWs1AdlAQts4WE6oYiEr+VKpFjinGocTRFOC3t+Fb
	 2H9myKldCKNfby9wfgyKhZrYH7/vF/kWeOHMNRKPRfuRkjNPAOZXjZ+YzjPHJeGQv8CXb
	 bvPaQ4yCT58BQdhyan/vQSTzbcccFRCUaDe7FIcXkoqwLq4koyxZUXHEGM6rAR6szc6Cy
	 BB6udQN/0pIqMh071X1obf2l/6tkzRqHBlkroA/4BAXxbmlP9X0Za5PDS+GoZBLHhLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796923917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=v+hEkx8qmv3K1a5yaXy+Ri8T6ca9jI2qRWcMtAYZvv4=;
	b=d4U7wfn/Ssz/91wiaPHxRA0BB9UiCFI+brzUIpxB66bs/iiONHbw6Fl4IKOSx994D3hP
	 HvYi3Afza7PYAW0VU0QXOH4RogoIHOUrd7Y5k0lkxeV6NkWfBo9bj6eQYF9PilQKaC4BX
	 WDxrhvVTTWmo25oCQxHmmDvXEgOYI4Pt872KqlPP6UowXkbqow2G0ztlM12mqtY58lkJO
	 MhaoCQLH/e9yZo+XkL3zrJYcRIZMF5ix2AUWVgtQgpC9GXOl2INpfdcvSBjV+xClCy54K
	 Zwa58l4Zy9+wIagPg2JejPwmNc2YqJLzqwIGOTYVZH8Laobp5QZtd0yUT/Z8iKGd5xA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796923917;
	bh=v+hEkx8qmv3K1a5yaXy+Ri8T6ca9jI2qRWcMtAYZvv4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qMqwYzvVGRlEI6eHeJVtsByQPJCEV2ChiCfcSyRQZzm31CNh2BvYXL/Un14ORZ1PR
	 v47zrPHZZBT2Sur5kXWhhYSPtQ/R5GyvdoIEMWeu0MZ2s92eS30jKUd5gy4g7oJjr6
	 a4vQsVyr4Evc6uIHyM/ihtyfpvsinyZd0LBvzuiPZ4Bs+Po0su10XfBfXTZ9Yp21O4
	 PqzOPzsYFeiF7QyIe4yF2aLowXe9Vfi4mk1MCe4dFD6sMQfEY5n/VQVkg8p6//4PvF
	 pEwFP0m60UWy2JQICyA9UHCYQKPFgXTRbyUfpGudDzOOwtlAvaep8APgI0iitEy8NM
	 GHIiiCh25C0yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DEDE360B13;
	Thu, 10 Dec 2026 17:31:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E8092478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:31:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D9D2781FB8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:31:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9wu2YNshNcXt for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:31:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7ABB881FB6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=itjy/zAW
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7ABB881FB6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:31:52 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bhzhxCAOwFYYXbhzhx5LjB; Thu, 10 Dec 2026 18:31:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796923909; bh=Q5DpDCaGKXOwdltl8Pn3+bD+l4ukItY3f3YHj/Fp4OA=;
 h=From:To:Subject:Date:MIME-Version;
 b=itjy/zAWUaqmHztZidkB6YyouYo/ig4JXaM5mvPJa8Qz9lNVjSsGrs7aqYQ/icnuv
 J2/TUqImB/NvUD384i34JmYKRV48fr/o7lXQKlvaNMrTF9WRCHGyz5HGFe64WKZ+gA
 CseCz43v3ZEsKa5YtJjEY23KS4va9xeL5DkKjRtGORtHxgEhJTDQnzoAK0WnFZU4YU
 gdH5CbOE+cjeDMaBu1+To+z2T3LsTgGUTeF0A9VRV/2zIErTJZN+ihR/rtPwPZUOwe
 vTsi0JSYoBGommbHxTizKUyAD5yrfMDvZYlEAnk4oyHFkCFVOu2otPTwK4nNmV2b1g
 csPPUvWKFlk7A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Tim Soubry <tim.soubry@mind.be>
Date: Thu, 10 Dec 2026 18:31:49 +0100
Message-ID: <20261210173149.3972707-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250711084708.1081039-1-tim.soubry@mind.be>
References: <20250711084708.1081039-1-tim.soubry@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAHDbm3IstE6wv79+AtZPk+GkbHudk0XRWO72JmlWvfUmsQEt7pGCuYPK+n3zpQYSAfv/zoEJMd96LxVyN0VxwuwZgb+17fOOQ8UN/teG75xx+FFppi6
 boIeQ0klhQRlHY/koQ40DzLE1iN0inGk2DhMdxgAj752PsBSMBi5AFINczdQR6GD3xHbuhFHd6BS42GDbVHk0avDU6+/fsfMQyLKgBDtFoU2sXyF4rxL/mqu
 6W/MPLTnWm1u6e5pvmJZtf6W8xv/6lUZAIysGaHGQt4mDy0O3YSrUw4SsoUwESz/cwdmJGuDF9yMEzEE5Xe8X5+YESENBSz6BayuF4UJD0w=
Subject: Re: [Buildroot] [PATCH 1/1] package/gdk-pixbuf: add patch for
 static build issues
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tim,

On 11/07/25, Tim Soubry wrote:
> +-  dependencies: gdk_pixbuf_deps,
> ++  dependencies: [ gdk_pixbuf_deps, included_loaders_deps ],

This exact change went upstream as commit d1a187d41975 ("build: Include
dependencies for builtin loaders"), released in gdk-pixbuf 2.43.4.

In the meantime Yegor sent a patch that backports that upstream commit
to our 2.42.12 [1], and it says it supersedes this one and Fabrice's
earlier fix [2]. A backport of the upstream commit, with a proper
"Upstream:" tag pointing at it, is preferable to a local patch pointing
at a merge request, so I think this one can be marked Superseded.

[1] https://patchwork.buildroot.org/project/buildroot/patch/20261112072420.2525558-1-yegorslists@googlemail.com/
[2] https://patchwork.buildroot.org/project/buildroot/patch/20240211154401.5516-1-fontaine.fabrice@gmail.com/

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
