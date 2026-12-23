Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE90606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nsiB5BN4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OMshnW5Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C14C60B12;
	Wed, 23 Dec 2026 11:10:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2fGoakshwazS; Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D4F060AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024201;
	b=Z+ZpadgVV0lrQgwPMtzL/sbJKCRh9HONeAmom9XzkG2QJvUu1E/eTRsV23uoPlQ+s7di
	 nWyiYEPLbWZyjGzdctRWZc2A4x94TdjfULMLEPBlrM9f2MPcV2HKeGcD8RQbBNTQHxKf6
	 62tnt+95yNAXZdF2VrQcGhtZJtlrMZHyPpwOzDsJroRHoehNushbbkKqbgho/Edbam+uL
	 IXH4fZGFZOgpmVfWM5132BC+itbALEz1zWj3pjO0KJwgtHmJJIz5Z5rcmghVeH/U7lRDo
	 hCviX7cZyCovhWTv5y7+7kx7zCw6yCk4L8ZvPzQmxq6OmyWEk0RsIBbTqIqN6LW+/KA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dZbBpfxvq9in4/ZKoTTI0E/RR/3pxKFZWATciY71F4E=;
	b=I1O0J9pbG5P+Ah4zfmoCAmfRhiFxX1//kk3VkbgO2wahXyq084iQYxNwdFlFI6So42KW
	 dHO4XQwd+gfBJWLadsDcdL+0W19UTTd0ksEm9/Q8Wojy9E3fyIdVAptosNLMEOnTjscCQ
	 OqcEZmWl4TZh01g1SRbsq7bctfytBulffRrKDcJLFjqsdwSXtgCT/a+iKsoSrXTDqYtuH
	 jxktxsphtedCEJNLqw2q5G1WEu9gmUI15q5ta7t/2lpge1pngwOnRveB3gOuzKr/8lKr4
	 Q7needyQJIpDaz3oUvCwP3vsmHhJmEwceCJH+i2w3WBH7FQrOcOde9p1Aa0V8plkF8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OMshnW5Z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024201;
	bh=dZbBpfxvq9in4/ZKoTTI0E/RR/3pxKFZWATciY71F4E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nsiB5BN4RJCap2eGqaU2ujYBAa2HVP0y7b+dcnfFKekhHo4STnaBj3psT+Pmc+bMI
	 g79utltEaGwEDNw+0YisHC0tUJMBCbLQ6RR7Fc+oo6nmlfbiLFcsR3M+h8uqL6ECMc
	 YHfbKZRFVr434qqnrpm86qx3a2/7vNszq/3ZeQ6ROap1/z3izwk0OU7k9+rToX5wUS
	 Hiuf+9WgpUrgQPBuODFQoUpUkNj99BDMmwUPdpw1BDe/RCIx0hGFGx94G1UmzpluWy
	 xKIQS5uEkgmPr2rUTSs9/pETY3HJK0NJXxOwNxPoBo4Ix3WsZdtzSDZH6HQ2yBWgw/
	 J/ZuE/oJ41Dzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D4F060AEA;
	Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 934ED75
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 906A560AF6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SuyNhnM9Tq6M for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:09:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6DEB460AE1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OMshnW5Z
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6DEB460AE1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEHx6Fo06VShgKEHxiLzS; Wed, 23 Dec 2026 12:09:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024198; bh=9R1uEBPE9grJxdVb2hWsGF/rVUJcfSng8bj5s96tT04=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OMshnW5Zrape8HJd7PlYwUKPRoUyyl5vrvD5poVsElghyQyPWFbNY0taUVytIvZVB
 G1b0RczwU4jA5bJYX2cQIArwSYz/AOGi1yzDXpnAaUyJbNsMaqaebud/EitKAArzZa
 x8jplThLWaXOMNGpb7P7MSV+riSu3/Ipv69DLjTeRuBMtm1busEjr/eauUlpmVp1SU
 fxEVqhXgC1cP8deWJLWe9WiE1Myeie0yXpTtjMtkXfDbAkqu/7tS6SeXkakQekYP7Q
 iNRwRB51LnyH97wte7XR+yZ8UgkxhcT3hHhyEF51TVi1iGtZxYZh/O3SvivuqBPYXT
 U008mOjRe3rGw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:09:57 +0100
Message-ID: <20261223110957.1753493-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618065137.3987932-3-james.hilliard1@gmail.com>
References: <20260618065137.3987932-1-james.hilliard1@gmail.com>
 <20260618065137.3987932-3-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP7i+EaONJ3Lo/5jIVgiAi3dDgJlPheRDG0mVmlJDYOdWWZyMeXoOg1AxQWyiR3Utll3vpfPmM+LppHjuiGMyYZXsZHvKYQrHUN+qMV84/o24NLRmmfV
 h6b4ARMR6jMzngLUfbiU7aZUry4XGPdN8PLebBpFQsFYC0BcGWsmk7+9S+qB/P2vbL0r56NY4kDJ0FskElIpM0+qSXxW1G9p1tmo9MhwYr/mJ625ilp5LEkL
 fMvDVnOZ+nQDB6qM9RWJ1yoHPSiu0q4c7zdeKU7ZxTQ36XYbAPgKczED8feAjWFvLg8vuPD72vFZavSulcwMlB/2ctO4EY0xGU2ZDxazqAFLJ1+nZpDmP9nc
 eWs03Kxf/9OAoiWDZttECVdnSx+KmfGQ6oOsGe1islXCE8nvMDQ=
Subject: Re: [Buildroot] [PATCH v3 3/3] package/python-async-timeout: use
 hash-based PyPI site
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

> -PYTHON_ASYNC_TIMEOUT_SITE = https://files.pythonhosted.org/packages/a5/ae/136395dfbfe00dfc94da3f3e136d0b13f394cba8f4841120e34226265780

With the preceding two patches applied, python-async-timeout-source
succeeded and all three archive checksums matched. Splitting the new
digest after the first two and four characters gives exactly the
directory path removed here.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
