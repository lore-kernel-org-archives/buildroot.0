Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D780606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MxErSqQY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Re6pieEm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79AC440C3A;
	Thu, 24 Dec 2026 08:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RlHuIM458DUo; Thu, 24 Dec 2026 08:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C29D40B2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102489;
	b=GR1OWLa1LgMN1pWfgZwKnngc+35bO19pNjFc9Hbla0b5+Sjivogrwygg/k1kq4Ud/pKF
	 Tw5U9s8gDy/04JvgBC29IGQBeKnq/uJ2+jDVoP1dtGhdK64pWBRH4x2G4VL+Vfw5cfAEh
	 JpFQObXV65CKCs8440yfzwjqKevQQMKRqi6bpWSklsiZpBhSFSKxIvbm7VEEtQqcyfmaE
	 NCyeB5k6BtiRAAg3Kqc7lPxU0LiJdTuN/v4DwXApi3KLSlfpRDZr78jqS2AaOrQQetPmn
	 G7+RPYPb7nC+4W2/NGyY8TLsU40M/rCdkdkrn4v3fqPGbG6Y/b3JUyx77CNCA6jtrkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=58CWbfcS1LVttnpBBy3nTN4pXtX08bQp2mP0kuzkAQc=;
	b=a99ZTbYqI8yfNjBHLTK2Ql+N334MHgKhTKQo/nuhsVRJuPWh8gDE4NSEeLyg7GAQ0eI4
	 Uw+6hehqlKtda1gSaioEYUhdTC1/RwptX4GqLNjt49yJQvIEwMol6VvlYT+N7t87UneUe
	 pcTpAjsL6LaovFL6YQ4XZM50fbFuTcBK2JL36jQlfTK516/DgrepoehRR1Ldyt0BMPbTa
	 lMM48baCliNvtMVP8DCkbZtPM/b272K4ZCed3kdExm+aijoB6na2G0G/XPw6ywKV/99VV
	 E0v+SE9Z1hPuPhT/H9L2FNNjCwxJt0U8q5qJuE7rLT+U4nuNF9Vwovrc7yNsqlNEO3Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Re6pieEm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102489;
	bh=58CWbfcS1LVttnpBBy3nTN4pXtX08bQp2mP0kuzkAQc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MxErSqQYdUqkcHiKlcvp60ySP70GWepK+EP794HABKOUR/zrz5LiDrkAIc6WsHguY
	 QRx0/ZOCYUwRPEoT4kpIkvgorda5KwMk4FvsGtqzT83AbESjz+79bf6pWGb8oxTM0V
	 q0XKOhhI3N2rkvt/zvjymNgBXJFnyWZyUEssMMhWzpe9o+KNOfBOzSOecMMqvbRw4n
	 ofgGZJMfMJYtC2eh2PCJXQ9Ydy5fen3zt+vaMz8bjKkQUbrcwbJmvWWnTMNmBL++cw
	 7UbD7r3TO81/sGYKU0/fsNPNTtbGVgLJibI3NqMRP884gXEgHCJuwCB7XOG+ztoyx9
	 /2k6nqGsfmVFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C29D40B2D;
	Thu, 24 Dec 2026 08:54:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F2E5D1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E36E540B1C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bo-9-ICL2ZIT for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0FD2240B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Re6pieEm
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0FD2240B2C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id geawxK39piOfWgeawx7N9d; Thu, 24 Dec 2026 09:54:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102482; bh=f/rBWUVXYllxFG/TV6HoehrWksCJgbacDX8+jWVUZKg=;
 h=From:To:Subject:Date:MIME-Version;
 b=Re6pieEmq74x3kIZm1GBzS1tKIHpZIc71uZsfwhPWzrH08cTIkoPCILXhB0HOtMBH
 XHyIjfydG46GOCphzO076noSr8eWgI88JkCYHfSadK1R/ZwXnrnV8JlPheVyDI2dGF
 IVVQ3fHZNi8jvQG7r9AH3QWzbbTL5ZMUhF+BQWmhvKH9N8gxFM+nIl0fo286/vz1Vz
 gjqN56oaTDUcdtGfQ/1FHl37ZjUE28xCg1VaNWENFWz0XAMrm0JclQ67+jmFxcuslr
 6CFh9CtLJi7ewmyOjIk8f07OOruran9KfApP9FGGGOqh9iHYBJwjrUDYIXMsZyMiPf
 +QGoSbByLALsw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 09:54:36 +0100
Message-ID: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO9mKUWda8SdUdJ3ZQq3WbqbHNyuacAdL/ulCox4j+ilGYGt7eLAlyn4ojzrrM4wiTn6kwWzmmhxr1BSbPbs4XMbpnZUJC1Ccw11PRVGGO7wDx/rdL0m
 g83Yntr130VHimSJAJKFSKy82gA9lklG8cob0qJh7zBjnAKJ1wMyOD18vnRidh78muIkfctaP0ho2Ntcx/7pmWDFIAAnhHmCbJdw16/uwKIo24M7pBJHmvOO
Subject: [Buildroot] [PATCH 01/10] package/c-icap: fix build with GCC 9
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GCC 15 compatibility patch adds a parameter to basic_close() but
omits its name in the function definition. GCC 9 rejects this with
"parameter name omitted".

Name the parameter as in the other close callbacks.

Fixes:
https://autobuild.buildroot.org/results/be695540953fc946ecf05659adcdce51153a8564

Fixes: b832fce891a3 ("package/c-icap: add patches to fix GCC 15.x build issues")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...Fix-module-operation-prototypes-to-fix-GCC-15.x-buil.patch | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/package/c-icap/0004-Fix-module-operation-prototypes-to-fix-GCC-15.x-buil.patch b/package/c-icap/0004-Fix-module-operation-prototypes-to-fix-GCC-15.x-buil.patch
index d161a49ba6..024e336e54 100644
--- a/package/c-icap/0004-Fix-module-operation-prototypes-to-fix-GCC-15.x-buil.patch
+++ b/package/c-icap/0004-Fix-module-operation-prototypes-to-fix-GCC-15.x-buil.patch
@@ -4,7 +4,9 @@ Date: Sun, 7 Sep 2025 17:45:00 +0200
 Subject: [PATCH] Fix module operation prototypes to fix GCC 15.x build
 
 Upstream: N/A, code has completely changed upstream
+[Giulio: name the basic_close parameter for GCC < 11]
 Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
 ---
  default_acl.c          | 4 ++--
  http_auth.c            | 8 ++++----
@@ -56,7 +58,7 @@ index b831bb1..0000b12 100644
  }
  
 -void basic_close()
-+void basic_close(struct ci_server_conf *)
++void basic_close(struct ci_server_conf *server_conf)
  {
      if (basic_authentication) {
          free(basic_authentication);
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
